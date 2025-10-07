
# Despliegue de infraestructura mediante Terragrunt y OpenTofu

## Desplegar modulos específicos
Este documento describe cómo desplegar infraestructura en AWS utilizando Terragrunt y OpenTofu, enfocándose en un módulo específico de una región y cuenta de AWS. Asegúrate de tener las credenciales de AWS configuradas correctamente en tu bastion host.

### Autenticación con AWS DevOps
Copiamos las credenciales del usuario de AWS DevOps segun ambiente(sbx,dev,uat,prd)a nuestro bastion host. Estas credenciales son necesarias para autenticar las operaciones de Terragrunt y OpenTofu. Asegúrate de que las credenciales tengan los permisos necesarios para crear y modificar recursos en AWS.
```bash
export AWS_ACCESS_KEY_ID="zzzzzzzzzzzzzzzzzzzzzzzz"
export AWS_SECRET_ACCESS_KEY="yyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"
```
### Ingresar al directorio de la infraestructura
Ingresamos al directorio de la infraestructura que queremos desplegar según el ambiente. Por ejemplo, para desplegar la infraestructura de una API REST especifico en la región us-east-1, ejecutamos:
```bash
cd terragrunt-infrastructure/test/us-east-1/api-rest-issued-device-administration-ccd
```
### Validar la copilación de Terragrunt
Antes de ejecutar cualquier comando de Terragrunt, es importante validar la configuración. Para ello,
ejecutamos el siguiente comando:
```bash
terragrunt validate
```
### Validamos los recursos que se van a crear o modificar
Para ver los cambios que se van a realizar en la infraestructura, ejecutamos:
```bash
terragrunt plan
```

### Desplegar la infraestructura
Una vez que hemos validado la configuración y revisado los cambios, podemos proceder a desplegar la infraestructura. Para ello, ejecutamos:
```bash
terragrunt apply
```


### Destruir la infraestructura
Si en algún momento necesitamos destruir la infraestructura, podemos hacerlo con el siguiente comando, teniendo en cuenta la ruta del directorio de la infraestructura:
```bash
terragrunt destroy
```


## Desplegar multiples modulos

### Validamos  múltiples recursos
Si  necesitas validar los recursos a crear o modificar múltiples recursos en diferentes cuentas o regiones, podemos utilizar el comando `run-all` de Terragrunt. Este comando nos permite ejecutar un comando en todos los módulos de Terragrunt en el directorio actual y sus subdirectorios. Por ejemplo, para validar todos los recursos en el directorio actual y sus subdirectorios, ejecutamos:
```bash
terragrunt run-all plan

```
### Desplegar múltiples recursos
Para desplegar múltiples recursos en diferentes cuentas o regiones, podemos utilizar el comando `run-all`
de Terragrunt. Este comando nos permite ejecutar un comando en todos los módulos de Terragrunt en el directorio actual y sus subdirectorios. Por ejemplo, para desplegar todos los recursos en el directorio actual y sus subdirectorios, ejecutamos:
```bash
terragrunt run-all apply
```

## Terragrunt commands
### validate
terragrunt validate
### plan
terragrunt plan
### apply
terragrunt apply
### destroy
terragrunt destroy
### output
terragrunt output

### run-all
terragrunt run-all plan
terragrunt run-all apply
terragrunt run-all output


### state block actions
terragrunt run-all plan -lock=false
terragrunt run-all apply -lock=false

- IMPORTANTE: lo mas rapido y certero es eliminar los items de dynamoDB que tenga los datos del bloqueo


## OpenTofu
https://opentofu.org/docs/language/providers/requirements/


## terragrunt
https://terragrunt.gruntwork.io/docs/getting-started/quick-start/

### Infraestructura terragrunt example
https://github.com/gruntwork-io/terragrunt-infrastructure-live-example

## Terragrunt multiple account
https://dev.to/aws-builders/multi-account-aws-deployments-with-terragrunt-4kod


### Validar terragrunt y github actions
https://skundunotes.com/2023/08/17/deploy-across-aws-accounts-like-a-pro-terragrunt-terraform-and-github-actions/

### Validation example
https://github.com/cloudposse/terraform-aws-api-gateway/blob/main/main.tf

## Validations ouputs
https://github.com/NanditaSahu03/terragrunt-dependencies-and-terraform-checks/blob/main/terragrunt_code/ec2/terragrunt.hcl