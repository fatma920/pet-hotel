# Fatma’s Pet Hotel · Lesson 13

| Staff member | Job | Badge | Door (scope) | Why this is the smallest that works |
|---|---|---|---|---|
| fatma-inspector | Food inspector | Reader | Storage account `storeroomfatma0909` | Lets the inspector find the account in the portal without viewing the entire resource group. |
| fatma-inspector | Food inspector | Storage Blob Data Reader | Container `fridge` | Lets the inspector list and read food without adding or removing it. Other containers are outside this grant. |
| sam | Pet sitter | Reader | Storage account `storeroomfatma0909` | Sam needs to find the storage account in the portal. He does not need to change its settings. |
| sam | Pet sitter | Storage Blob Data Contributor | Container `fridge` | Sam needs to upload and delete food. Data Reader cannot do either. This scope confines those rights to one container. |
| fatma-accountant | Accountant | Cost Management Reader | Resource group `rg-floor-fatma` | The accountant needs to review costs across this floor without editing budgets or seeing costs across the whole subscription. |
| fatma-accountant | Accountant | Reader | Storage account only | Allows viewing storage account settings without modifying resources or reading blob contents. |


## Limits of the built-in roles

Storage Blob Data Contributor also permits reading and overwriting blobs and deleting the scoped container. Cost Management Reader includes related read access to budgets and resource metadata. Stricter limits would require custom roles. These rows describe direct assignments only.
