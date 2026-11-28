#!/usr/bin/env bash
# Prepare an emulator for daystack Phone briefs. Fake data only: the screenshots
# are sent to a model provider, so never put real contacts here.
# Usage: bash scripts/phone/seed.sh [package]   (default org.daystack.phone.debug)
set -u
PKG="${1:-org.daystack.phone.debug}"

for p in READ_CONTACTS WRITE_CONTACTS READ_PHONE_STATE CALL_PHONE READ_CALL_LOG WRITE_CALL_LOG POST_NOTIFICATIONS; do
  adb shell pm grant "$PKG" "android.permission.$p" 2>/dev/null || echo "grant $p skipped"
done
adb shell cmd role add-role-holder --user 0 android.app.role.DIALER "$PKG" 2>&1 | tail -1

add_contact() { # name number
  adb shell content insert --uri content://com.android.contacts/raw_contacts \
    --bind account_type:n: --bind account_name:n: >/dev/null
  local id
  id=$(adb shell content query --uri content://com.android.contacts/raw_contacts --projection _id \
       | tail -1 | sed -n 's/.*_id=\([0-9]*\).*/\1/p')
  [ -n "$id" ] || { echo "no raw contact id for $1"; return 1; }
  adb shell content insert --uri content://com.android.contacts/data --bind raw_contact_id:i:"$id" \
    --bind mimetype:s:vnd.android.cursor.item/name --bind "data1:s:'$1'" >/dev/null
  adb shell content insert --uri content://com.android.contacts/data --bind raw_contact_id:i:"$id" \
    --bind mimetype:s:vnd.android.cursor.item/phone_v2 --bind "data1:s:'$2'" --bind data2:i:2 >/dev/null
}
add_call() { # number type(1 in,2 out,3 missed) minutes_ago
  local now ts
  now=$(date +%s); ts=$(( (now - $3 * 60) * 1000 ))
  adb shell content insert --uri content://call_log/calls --bind number:s:"$1" --bind type:i:"$2" \
    --bind date:l:"$ts" --bind duration:i:$(( $2 == 3 ? 0 : 75 )) --bind new:i:1 >/dev/null
}

add_contact "Ada Lovelace"   "+1 555 010 0101"
add_contact "Ben Okafor"     "+1 555 010 0102"
add_contact "Chloe Martin"   "+1 555 010 0103"
add_contact "Dev Patel"      "+1 555 010 0104"
add_contact "Elena Rossi"    "+1 555 010 0105"

add_call "+15550100101" 3 5
add_call "+15550100102" 2 60
add_call "+15550100102" 2 62
add_call "+15550100103" 1 300
add_call "+15550100199" 3 1500   # unknown number
add_call "+15550100104" 1 2900

# Star two contacts so the Home favourites row has something to show
for who in "Ada Lovelace" "Ben Okafor"; do
  cid=$(adb shell content query --uri content://com.android.contacts/contacts --projection _id:display_name \
        | grep "display_name=$who" | sed -n 's/.*_id=\([0-9]*\),.*/\1/p' | head -1)
  [ -n "$cid" ] && adb shell content update --uri "content://com.android.contacts/contacts/$cid" --bind starred:i:1 >/dev/null
done

echo "contacts: $(adb shell content query --uri content://com.android.contacts/contacts --projection _id | wc -l)"
echo "calls:    $(adb shell content query --uri content://call_log/calls --projection _id | wc -l)"
