# azure-tfexport


This repo demonstrate the steps to import azure resources into terraform using the aztfexport tool.

## Step 1

clone the repo - 

- Navigate to the setup folder and run the install scripts -  install the following scripts - ensure to make them executable
run on each file
```
e.g chmod +x install-az.sh
 - install-az.sh
 - install-aztfexport.sh
 - install-terraform.sh
 - install-tfsec.sh
```


## Run the Aaztfexport tool to start exporting azure resource from a resource group to terraform

```
 aztfexport resource-group careerkloud-intern

```
![Diagram](setup/aztfexport.png)
![Diagram](setup/aztfexport2.png)

- Next -  Follow the instructions to complete the migration
- If the main.tf file is locked or in accessible due to permissions issue -  run the command below

```
sudo chown 777 main.tf 
```




### Exposed Secrets and Migration Validity
Post export hash and secret keys may be exposed to the public: git prevents pushing code with secrets.
To fix this ->
- 1. review all exposed keys and replaced them
- 2. use terraforn scanning tools to scan the entire repo -  tfsec/trivy

### Installing tfsec


  1. go the the tfsec link and download homebrew to your codespace - https://aquasecurity.github.io/tfsec/v1.28.1/guides/installation/. Click on home brew -> hhttps://brew.sh/
  2. download and install brew - /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  3. 
  ```
  Add brew bin to your path
  export PATH=/home/linuxbrew/.linuxbrew/bin:$PATH
  Alternatively run the following command

- Run these commands in your terminal to add Homebrew to your PATH:
    echo >> /home/codespace/.bashrc
    echo 'eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv bash)"' >> /home/codespace/.bashrc
    eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv bash)"
- Install Homebrew's dependencies if you have sudo access:
    sudo apt-get install build-essential
  For more information, see:
    https://docs.brew.sh/Homebrew-on-Linux
- Run brew help to get started
- Further documentation:
    https://docs.brew.sh
```
- 4. Install tfsec -> 
 brew install tfsec
- next run -> tfsec . --concise-output

Alternativey you could run the install script to deploy tfsec and trivy

```
- chmod +x install-tfsec.sh
- ./install-tfsec.sh

```
```
- next run -> tfsec . --concise-output
or using trivy -  as the preferred option
trivy fs .

```
The trivy scan report displays all vulnerabilities and exposed secrets in the code

Run both commands to report the exposed secrets with trivy while tfsec -  report reveals any issue with the terraform setup
```
tfsec . --concise-output
```