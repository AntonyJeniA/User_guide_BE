## IMPORTANT
- Ensure Proper Folders are set in `.gitlab-ci.yml`
- Ensure Proper Folders are set in `build.sh`


## Domain Access
- LOCAL_BUILD `http://localhost:41414/`
- DEV `https://dev.mnserviceproviders.com/api/`
- UAT `https://uat.mnserviceproviders.com/api/`
- Production `https://mnserviceproviders.com/api/`

## Default MetaData
- SCM Repo `git@scm1.mnsp.co.in:infra_self/billing_app_module/backend.git`

## Building App
```
bash ./build.sh build
bash -x ./build.sh dev
bash -x ./build.sh uat
bash -x ./build.sh prod
```


## Open Integrated Terminal with UBUNTU (For pushing to new repository)

```
git init
git remote add origin git@scm1.mnsp.co.in:ug_tour/be_ug_tour.git
git fetch origin

git checkout -b main origin/main
git checkout -b development origin/development
```

## Below command used for Ceating new branch

```
git checkout -b development_v2
git status
```

## For Updaing to the repository

```
git add .
git commit -m 'Index page correct and DB password correct'
git push
OR
git push --set-upstream origin development_v1
```

## Git Clone

```
git clone -b initial_setup git@scm1.mnsp.co.in:infra_self/billing_app_v2.git .
```

## Pull the latest repository
```
git checkout -- readme.md
git pull origin initial_setup
```