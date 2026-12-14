#!/usr/bin/env bash
# Runs the 7 checks from Step 13. Start the server first: npm run dev
BASE=localhost:3000/api/v1/users
JSON='Content-Type: application/json'
EMAIL="sita$RANDOM@example.com"

echo "== 1. Create (201)"
RES=$(curl -s -i -X POST $BASE -H "$JSON" -d '{"firstName":"Sita","lastName":"Gurung","email":"'$EMAIL'","password":"Secret123","phone":"+977-9800000002","dateOfBirth":"2002-11-03","address":{"street":"Lakeside Road 5","city":"Pokhara","postalCode":"33700","country":"Nepal"}}')
echo "$RES"
ID=$(echo "$RES" | grep -i '^location:' | tr -d '\r' | awk -F/ '{print $NF}')

echo -e "\n\n== 2. List (200)";   curl -s -w "\nHTTP %{http_code}\n" $BASE
echo -e "\n== 3. Get one (200)";  curl -s -w "\nHTTP %{http_code}\n" $BASE/$ID
echo -e "\n== 4. Update (200)";   curl -s -w "\nHTTP %{http_code}\n" -X PATCH $BASE/$ID -H "$JSON" -d '{"phone":"+977-9811111111"}'
echo -e "\n== 5. Duplicate (409)"; curl -s -w "\nHTTP %{http_code}\n" -X POST $BASE -H "$JSON" -d '{"firstName":"X","lastName":"Y","email":"'${EMAIL^^}'","password":"Secret123"}'
echo -e "\n== 6. Admin (400)";    curl -s -w "\nHTTP %{http_code}\n" -X POST $BASE -H "$JSON" -d '{"firstName":"Eve","lastName":"H","email":"eve@x.com","password":"Secret123","role":"admin"}'
echo -e "\n== 7. Delete (204), then get (404)"
curl -s -o /dev/null -w "%{http_code}\n" -X DELETE $BASE/$ID
curl -s -o /dev/null -w "%{http_code}\n" $BASE/$ID
