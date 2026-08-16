# AWS Static Website with CloudFront CDN

An Infrastructure-as-Code project designed to host a static website on **Amazon S3** and distribute it globally using **Amazon CloudFront**.

The project focuses on understanding the architecture and Terraform configuration required to connect object storage with a Content Delivery Network (CDN).

> **Deployment Note:** This project was not applied to AWS in its final documented state because my AWS account is outside the Free Tier, and I do not currently have the budget to incur additional AWS charges. The Terraform configuration is included for review and learning purposes.

## Project Overview

The objective of this project was to design and provision the infrastructure for a static website using Amazon S3 and Amazon CloudFront.

The architecture separates:

* **Storage** — Amazon S3 stores the website content.
* **Content Delivery** — Amazon CloudFront acts as the CDN and delivers cached content to users.
* **Infrastructure Management** — Terraform defines the AWS infrastructure as code.

The project was structured to keep each AWS service in its own Terraform file, making the infrastructure easier to understand, maintain, and extend.

## Architecture

```text
                         User
                           |
                           | Web Request
                           v
                  +------------------+
                  |  Amazon          |
                  |  CloudFront      |
                  |  CDN             |
                  +--------+---------+
                           |
                           | Origin Request
                           v
                  +------------------+
                  |    Amazon S3     |
                  | Static Website   |
                  |    Content       |
                  +------------------+
```

### Request Flow

1. A user requests the website.
2. The request reaches the CloudFront distribution.
3. CloudFront checks its cache for the requested object.
4. If the object is cached, CloudFront can serve it from an edge location.
5. If the object is not cached, CloudFront retrieves it from the S3 origin.
6. The content is delivered to the user.

This demonstrates the basic relationship between an **origin** and a **CDN**.

## AWS Services

| Service           | Purpose                           |
| ----------------- | --------------------------------- |
| Amazon S3         | Object storage and website origin |
| Amazon CloudFront | CDN and content delivery          |
| Terraform         | Infrastructure as Code            |

## Infrastructure as Code

The AWS infrastructure is defined using Terraform.

Rather than manually creating the S3 bucket and CloudFront distribution through the AWS Management Console, the resources are represented as Terraform configuration.

The intended Terraform workflow is:

```bash
terraform init
terraform validate
terraform plan
terraform apply
```

### Deployment Status

The project has **not been applied using `terraform apply` in its current documented state**.

This is intentional because my AWS account is **outside the Free Tier**, and I am currently avoiding additional AWS usage charges.

Therefore:

* The Terraform configuration is available for inspection.
* The intended architecture is documented.
* The project can be deployed by someone with an appropriate AWS environment.
* No claim is being made that the final Terraform configuration is currently running in AWS.

This distinction is important because Infrastructure as Code can be developed and reviewed without necessarily keeping cloud resources running.

## Project Structure

Each AWS service has its own Terraform file.

```text
aws-static-website-cdn/
│
├── provider.tf
├── s3.tf
├── cloudfront.tf
├── outputs.tf
└── README.md
```

### File Responsibilities

#### `provider.tf`

Defines the AWS provider used by Terraform.

#### `s3.tf`

Contains the Amazon S3 infrastructure configuration.

#### `cloudfront.tf`

Contains the Amazon CloudFront distribution configuration.

#### `outputs.tf`

Defines useful Terraform outputs generated after deployment.

#### `README.md`

Documents the architecture, Terraform configuration, deployment process, and project decisions.

## Planned Deployment

If deployed in an AWS environment, the intended process would be:

### 1. Initialize Terraform

```bash
terraform init
```

### 2. Validate the Configuration

```bash
terraform validate
```

### 3. Review the Infrastructure Plan

```bash
terraform plan
```

This allows the resources Terraform intends to create to be reviewed before deployment.

### 4. Apply the Configuration

```bash
terraform apply
```

After successful deployment, the S3 bucket would serve as the origin for the CloudFront distribution.

### 5. Upload Website Content

The static website content, such as `index.html`, would then be uploaded to the S3 bucket.

For this repository, website content is **not included** because the project is focused on the AWS infrastructure and Terraform configuration.

## Why CloudFront?

S3 provides storage for static website assets, while CloudFront provides the content delivery layer.

Without a CDN:

```text
User → S3
```

With CloudFront:

```text
User → CloudFront → S3
```

CloudFront can cache content at AWS edge locations, allowing frequently requested content to be delivered from locations closer to users.

This architecture also provides a foundation for adding additional AWS capabilities in future versions.

## Key Concepts Demonstrated

### Amazon S3

Understanding how object storage can be used as an origin for static website content.

### Amazon CloudFront

Understanding how a CDN sits between users and an origin to distribute and cache content.

### Origin and Distribution

Understanding the relationship between:

```text
CloudFront Distribution
        |
        v
      Origin
        |
        v
       S3
```

### Infrastructure as Code

Using Terraform to define cloud infrastructure in a repeatable and version-controlled format.

### Infrastructure Organization

Separating Terraform configuration by service helps make the project easier to navigate and maintain.

## What I Learned

This project helped me strengthen my understanding of how AWS services fit together rather than learning each service in isolation.

Key takeaways include:

* S3 can act as an origin for static content.
* CloudFront provides the content delivery layer in front of the origin.
* CDN caching can reduce repeated requests to the origin.
* Terraform allows infrastructure to be defined and reviewed as code.
* Separating infrastructure configuration by service improves project organization.
* `terraform plan` provides an opportunity to review infrastructure changes before applying them.
* Cloud infrastructure should be designed with cost considerations in mind.

## Cost Awareness

Cloud costs are an important part of cloud engineering.

Because this AWS account is outside the Free Tier, I chose not to run `terraform apply` for the final version of this project.

This decision reflects an important cloud engineering principle:

> Infrastructure should be deployed with both technical requirements and operational costs in mind.

Rather than keeping unused resources running solely for demonstration purposes, the project is documented as Infrastructure as Code so that the architecture can be reviewed and deployed when an appropriate AWS environment is available.

## Future Improvements

If deployed in a suitable AWS environment, the project could be extended with:

* Automated static website deployment
* GitHub Actions CI/CD
* Custom domain configuration
* HTTPS
* CloudFront access logging
* CloudWatch monitoring
* AWS WAF
* Automated CloudFront cache invalidation
* Improved S3 and CloudFront security controls

These additions would move the project toward a more production-oriented static website architecture.

## Skills Demonstrated

### AWS

`Amazon S3` `Amazon CloudFront`

### Infrastructure as Code

`Terraform` `HCL`

### Cloud Engineering

`CDN Architecture` `Object Storage` `Caching` `Origin Architecture`

### Development Tools

`Git` `GitHub` `AWS CLI`

## Project Evidence

Because the final infrastructure is not currently running, this repository focuses on the Terraform implementation and architectural design.

The repository can include:

```text
screenshots/
├── terraform-configuration.png
├── architecture.png
└── terraform-plan.png
```

The `terraform plan` screenshot can be particularly useful because it demonstrates the resources Terraform intends to provision without requiring the resources to remain active in AWS.

## Conclusion

This project demonstrates the design of a simple AWS static website architecture using:

```text
Terraform
    |
    v
Amazon S3
    |
    v
Amazon CloudFront
```

Although the infrastructure was not deployed in the final version due to AWS cost considerations, the Terraform configuration provides a reproducible representation of the intended architecture.

The project also reinforces an important part of cloud engineering: **understanding not only how to build infrastructure, but when and why to deploy it.**

## About

I am a Computer Science graduate developing practical skills in **AWS Cloud Engineering, Cloud Security, and Infrastructure as Code**.

I am building hands-on projects with AWS and Terraform to strengthen my understanding of cloud architecture, infrastructure automation, and secure cloud deployments.

If you are interested in AWS, Terraform, Cloud Engineering, or Cloud Security, feel free to explore the repository and follow my progress as I continue building and documenting practical cloud projects.

---

If you found this project useful, consider starring the repository and following for more AWS and Terraform projects.
