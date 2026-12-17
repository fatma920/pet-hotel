#!/bin/bash

# Lesson 13 - Pet Hotel
# Fatma Al Junaibi
set -e

# Hotel settings
DOMAIN=$(az rest --method get \
  --url "https://graph.microsoft.com/v1.0/domains" \
  --query "value[?isDefault].id" -o tsv)

RG="rg-floor-fatma"
ST="storeroomfatma0909"

# Define the scopes
FLOOR=$(az group show -n "$RG" --query id -o tsv)

STOREROOM=$(az storage account show \
  -n "$ST" -g "$RG" --query id -o tsv)

FRIDGE="$STOREROOM/blobServices/default/containers/fridge"

# 1. Food Inspector
read -s -p "Inspector temporary password: " PW
echo

INSPECTOR=$(az ad user create \
  --display-name "Fatma Food Inspector" \
  --user-principal-name "fatma-inspector@$DOMAIN" \
  --password "$PW" \
  --force-change-password-next-sign-in true \
  --query id -o tsv)

unset PW

# Find the storage room
az role assignment create \
  --assignee-object-id "$INSPECTOR" \
  --assignee-principal-type User \
  --role "Reader" \
  --scope "$STOREROOM"

# Read food inside the fridge
az role assignment create \
  --assignee-object-id "$INSPECTOR" \
  --assignee-principal-type User \
  --role "Storage Blob Data Reader" \
  --scope "$FRIDGE"

# 2. Pet Sitter
read -s -p "Sitter temporary password: " PW
echo

SAM=$(az ad user create \
  --display-name "Sam Sitter" \
  --user-principal-name "sam@$DOMAIN" \
  --password "$PW" \
  --force-change-password-next-sign-in true \
  --query id -o tsv)

unset PW

# Find the storage room
az role assignment create \
  --assignee-object-id "$SAM" \
  --assignee-principal-type User \
  --role "Reader" \
  --scope "$STOREROOM"

# Add, read and remove food
az role assignment create \
  --assignee-object-id "$SAM" \
  --assignee-principal-type User \
  --role "Storage Blob Data Contributor" \
  --scope "$FRIDGE"

# 3. Accountant
read -s -p "Accountant temporary password: " PW
echo

ACCOUNTANT=$(az ad user create \
  --display-name "Fatma Accountant" \
  --user-principal-name "fatma-accountant@$DOMAIN" \
  --password "$PW" \
  --force-change-password-next-sign-in true \
  --query id -o tsv)

unset PW

# View costs of the floor
az role assignment create \
  --assignee-object-id "$ACCOUNTANT" \
  --assignee-principal-type User \
  --role "Cost Management Reader" \
  --scope "$FLOOR"

# Display the badge board
az role assignment list --all \
  --query "[?scope=='$FLOOR' || starts_with(scope,'$FLOOR/')].{Staff:principalName,Badge:roleDefinitionName,Door:scope}" \
  -o table

# Night guard: walks around at night and checks everything is in place
az ad user create --display-name "Nora Nightguard" --user-principal-name nora@$DOMAIN \
  --password "$PW" --force-change-password-next-sign-in true -o table
az role assignment create --assignee nora@$DOMAIN --role Reader --scope $FLOOR -o table