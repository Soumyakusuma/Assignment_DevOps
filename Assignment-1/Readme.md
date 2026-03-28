---- Booking Service for Tummoc-------

--- Infra is created using Terraform:
    Resources created- EC2, SG, S3, VPC, IGW, Public Subnet, Private Subnet, Route tables, Routes

--- Docker file is implemented for Booking Service:
   which is a Node js based application (sample Docker Compose file is written for Booking Nodejs Application)

--- Helm Charts were implemented for Dockerized application:
    Includes- Values.yaml, Chart.yaml, Templates which contain Deployment.yaml, Service.yaml, and hpa.yaml

--- Implemented a complete CI/CD pipeline using Jenkins with separate pipelines for CI and CD:
    CI Pipeline:
    Builds the application
    Creates Docker images
    Pushes images to a container registry
    Triggers the CD pipeline
    CD Pipeline:
    Deploys the application to Kubernetes using Helm  
    Validates deployment status
    Automatically rolls back to the previous version in case of failure
    Executes environment-specific testing after deployment

--- Monitoring is implemented using Promethus:
    Promethus.yaml is configured to scrape the required targets and alert manager is included to send the alert if any instance goes down
