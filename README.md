# iikg3005-assignment2

# CI/CD Pipeline Workflows

Dette repoet bruker GitHub Actions til å håndtere **plan**, **apply** og **deployment** av Terraform-kode mot **staging- og produksjonsmiljøer**.  
Pipeline er strukturert rundt branch-strategien `feature/* → develop → main`.

---

## Workflow-oversikt
### 0.Bootstrap Network
- **Fil:** `.github/workflows/bootstrap-network.yml`
- **Kjører når:**
  - Manuelt trigget via **Actions → Run workflow**
- **Hva gjør den:**
  - Kjører `terraform init`, `plan` og `apply` på **staging/network**
  - Oppretter den første **remote state-filen** i Terraform Cloud
- **Formål:**  
  Denne workflowen må kjøres **én gang først** slik at `terraform_remote_state` kan brukes i frontend-modulen.  
  Uten bootstrap finnes det ingen state å hente outputs fra, og derfor vil plan/apply for frontend feile.



### 1. Plan Staging
- **Fil:** `.github/workflows/staging.yml`
- **Kjører når:**
  - En **PR opprettes eller oppdateres mot `develop`**
- **Hva gjør den:**
  - Kjører `terraform init`, `validate` og `plan` på **staging/network** og **staging/frontend**
  - Brukes som **status checks** på PR-en (må være grønne før merge)
- **Formål:** Sikrer at endringer kan rulles ut i STAGING uten å feile.

---

### 2. Apply Staging
- **Fil:** `.github/workflows/staging.yml`
- **Kjører når:**
  - Endringer merges til `develop`
- **Hva gjør den:**
  - Kjører `terraform apply` først på **staging/network**, deretter på **staging/frontend**
  - Etter vellykket utrulling opprettes automatisk en **PR fra `develop` til `main`**
- **Formål:** Automatisk utrulling til STAGING-miljøet og klargjøring for prod.

---

### 3. Plan Prod
- **Fil:** `.github/workflows/prod.yml`
- **Kjører når:**
  - En **PR opprettes eller oppdateres mot `main`**
- **Hva gjør den:**
  - Kjører `terraform init`, `validate` og `plan` på **prod/network** og **prod/frontend**
  - Brukes som **status checks** på PR-en til `main`
- **Formål:** Sjekker at prod-konfigurasjonen kan kjøres uten feil, før utrulling.

---

### 4. Apply Prod
- **Fil:** `.github/workflows/prod.yml`
- **Kjører når:**
  - Endringer merges til `main`
- **Hva gjør den:**
  - Kjører `terraform apply` på **prod/network** og **prod/frontend**
  - Bruker GitHub **environment approval** (`production`) → krever manuell godkjenning før kjøring
- **Formål:** Sikrer at prod-utrulling aldri skjer uten menneskelig godkjenning.

---

### 5. Destroy (valgfritt)
- **Fil:** `.github/workflows/destroy.yml`
- **Kjører når:**
  - Manuelt trigget via **Actions → Run workflow**
- **Inputs:**
  - `environment`: `staging` eller `prod`
  - `stack`: `network`, `frontend` eller `both`
- **Hva gjør den:**
  - Kjører `terraform destroy` på valgt miljø og stack
  - Krever eget **environment med reviewers** for å godkjennes
- **Formål:** Gir en trygg, manuell måte å rydde opp ressurser på.

---

## Pipeline Flyt
feature/* branch
│
└── PR → develop
│
└─▶ Plan Staging (terraform plan)
│
▼
Merge til develop
│
└─▶ Apply Staging (terraform apply)
│
└─▶ Automatisk PR develop → main
│
└─▶ Plan Prod (terraform plan)
│
▼
Merge til main
│
└─▶ Apply Prod (terraform apply) + Manual Approva
