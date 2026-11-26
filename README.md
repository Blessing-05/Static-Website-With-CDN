# AWS Static Website with CloudFront CDN

An Infrastructure-as-Code project using **Amazon S3, Amazon CloudFront, and Terraform** to design a static website hosting and content delivery architecture.

The project focuses on defining AWS infrastructure with Terraform, connecting Amazon S3 to a CloudFront distribution, and understanding how a Content Delivery Network (CDN) can improve content delivery.

## Project Overview

The objective of this project was to configure the AWS infrastructure required to store static website content in Amazon S3 and distribute it through Amazon CloudFront.

The infrastructure is defined using Terraform, allowing AWS resources to be managed through code rather than manually configured through the AWS Management Console.

The project demonstrates:

- Amazon S3 as an object storage origin.
- Amazon CloudFront as a content delivery layer.
- Terraform for Infrastructure as Code.
- Infrastructure planning and validation before deployment.
- Cost-aware decision-making when working with AWS resources.

**Website Attribution:** The HTML website included in the `website/` directory is sample code obtained from an external source. I did not develop the website itself. My focus in this project was on the AWS infrastructure configuration and the integration of S3 with CloudFront using Terraform.

## Architecture

```text
                     Website Visitor
                           |
                           | Web Request
                           v
                  +-------------------+
                  |                   |
                  |   Amazon          |
                  |   CloudFront     |
                  |   CDN            |
                  |                   |
                  +---------+---------+
                            |
                            | Origin Request
                            v
                  +-------------------+
                  |                   |
                  |   Amazon S3       |
                  |   Bucket          |
                  |                   |
                  +-------------------+
                            |
                            v
                     Static Content
```

### Request Flow

1. A visitor requests website content.
2. The request reaches the CloudFront distribution.
3. CloudFront checks its cache for the requested object.
4. If the object is cached, CloudFront can serve it from an edge location.
5. If the object is not cached, CloudFront retrieves it from the S3 origin.
6. CloudFront delivers the requested content to the visitor.

This architecture demonstrates the relationship between an origin and a CDN.

## AWS Services

| Service | Purpose |
|---|---|
| Amazon S3 | Stores static website content |
| Amazon CloudFront | Distributes and caches content |
| Terraform | Defines AWS infrastructure as code |

## Infrastructure as Code

The AWS infrastructure is defined using Terraform and HashiCorp Configuration Language (HCL).

Each AWS service is configured in a separate Terraform file to improve readability and organization.

Instead of manually creating resources through the AWS Management Console, Terraform describes the intended infrastructure in a repeatable and version-controlled format.

### Terraform Workflow

The project uses the following Terraform workflow:

```bash
terraform init
terraform validate
terraform plan
```

The commands serve the following purposes:

| Command | Purpose |
|---|---|
| `terraform init` | Initializes the Terraform working directory and provider plugins |
| `terraform validate` | Checks the Terraform configuration for syntax and structural errors |
| `terraform plan` | Reviews the infrastructure changes Terraform intends to make |

The Terraform plan for this project showed:

```text
Plan: 6 to add, 0 to change, 0 to destroy.
```

This indicates that Terraform identified six resources to create, with no existing resources to modify or destroy in that plan.

## Project Structure

```text
Static_Website_With_CDN/
│
├── .terraform/
├── website/
│   └── index.html
│
├── .gitignore
├── .terraform.lock.hcl
├── cloudfront.tf
├── outputs.tf
├── provider.tf
├── README.md
└── s3.tf
```

### File Responsibilities

**`provider.tf`**

Defines the AWS provider configuration.

**`s3.tf`**

Contains the Amazon S3 infrastructure configuration.

**`cloudfront.tf`**

Contains the Amazon CloudFront distribution configuration.

**`outputs.tf`**

Defines Terraform outputs, including the CloudFront distribution domain name and S3 bucket name where configured.

**`website/index.html`**

Contains sample website HTML obtained from an external source. The website itself was not developed by me.

**`.terraform.lock.hcl`**

Records the selected Terraform provider versions to support consistent provider installation.

**`.gitignore`**

Excludes files and directories that should not be committed to the repository.

## Why Amazon CloudFront?

Amazon S3 provides object storage for static website content, while CloudFront provides a content delivery layer in front of the origin.

Without a CDN:

```text
Visitor → Amazon S3
```

With CloudFront:

```text
Visitor → CloudFront → Amazon S3
```

CloudFront can cache frequently requested objects at edge locations, allowing content to be delivered from locations closer to visitors.

This can improve content delivery performance and reduce repeated requests to the S3 origin, depending on caching behavior and configuration.

## Cost Awareness

Cloud costs were an important consideration during this project.

My AWS account is outside the Free Tier, and I am currently avoiding additional AWS charges.

For this reason, I did not run `terraform apply` for the final documented infrastructure.

Instead, I used Terraform's initialization, validation, and planning workflow to review the configuration and understand the resources Terraform intended to provision.

The final infrastructure has not been deployed in its current documented state.

This project demonstrates that infrastructure can be designed, defined, and reviewed as code without keeping cloud resources running unnecessarily.

## Key Concepts Demonstrated

### Amazon S3

Understanding how object storage can be used to store static website assets.

### Amazon CloudFront

Understanding CDN architecture, caching, edge locations, and content delivery.

### Origin Architecture

Understanding how a CloudFront distribution connects to an origin and retrieves content when necessary.

### Infrastructure as Code

Using Terraform to define AWS infrastructure in a repeatable and version-controlled format.

### Terraform Planning

Using `terraform plan` to review intended infrastructure changes before deployment.

### Cost-Aware Cloud Engineering

Considering operational costs before provisioning AWS resources.

## What I Learned

This project helped me strengthen my understanding of how AWS services work together to support static content delivery.

Key takeaways include:

- Amazon S3 can store static website assets.
- CloudFront can distribute content through a CDN.
- CDN caching can reduce repeated requests to the origin.
- Terraform allows infrastructure to be defined and reviewed as code.
- Separating Terraform resources by service improves project organization.
- Terraform planning provides visibility into proposed infrastructure changes.
- Cloud infrastructure should be designed with cost considerations in mind.

## Future Improvements

Future iterations of this project could include:

- Automated website deployment to Amazon S3.
- GitHub Actions for CI/CD.
- Custom domain configuration.
- HTTPS configuration.
- CloudFront access logging.
- CloudWatch monitoring.
- AWS WAF integration.
- Automated CloudFront cache invalidation.
- Additional S3 and CloudFront security controls.

These improvements would extend the project toward a more production-oriented static website delivery architecture.

## Skills and Technologies

**AWS**

`Amazon S3` · `Amazon CloudFront`

**Infrastructure as Code**

`Terraform` · `HCL`

**Cloud Engineering**

`CDN Architecture` · `Object Storage` · `Caching` · `Origin Architecture` · `Cost Awareness`

**Development Tools**

`Git` · `GitHub` · `AWS CLI`

## Project Evidence

The repository includes Terraform configuration and documentation of the intended AWS architecture.

Screenshots can be added to demonstrate the infrastructure configuration and planning process:

```text
screenshots/
├── terraform-configuration.png
├── architecture.png
└── terraform-plan.png
```

The Terraform plan screenshot is particularly useful because it demonstrates the resources Terraform intended to provision without requiring the final infrastructure to remain active in AWS.

## Conclusion

This project explores the design of a static website delivery architecture using Amazon S3, Amazon CloudFront, and Terraform.

Although the final infrastructure was not deployed due to cost considerations, the Terraform configuration provides a representation of the intended AWS architecture.

The project strengthened my understanding of how AWS services interact and how Infrastructure as Code can be used to define, review, and manage cloud resources.

It also reinforced an important cloud engineering principle: infrastructure decisions should consider technical requirements, security, and operational costs.

## About

I am a Computer Science graduate developing practical skills in **AWS Cloud Engineering, Cloud Security, and Infrastructure as Code**.

I am building and documenting cloud projects to strengthen my understanding of AWS architecture, infrastructure automation, and secure cloud deployments.

I welcome opportunities to connect with others working in AWS, Terraform, Cloud Engineering, and Cloud Security.

If you find this project useful, feel free to star the repository or connect with me on GitHub.