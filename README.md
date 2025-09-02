
# 📝 Todo Application

A full-stack **Todo List Application** built with:

- **Frontend:** React
- **Backend:** Node.js + Express
- **Database:** MongoDB
- **Containerization:** Docker \& Docker Compose
- **Infrastructure as Code (IaC):** Terraform + AWS EC2

This repository demonstrates how to build, deploy, and manage a full-stack application with **infrastructure automation**.

***

## 🚀 Features

- CRUD operations for managing todos
- React-based responsive frontend
- RESTful Node.js backend
- MongoDB database
- Dockerized services with `docker-compose`
- Terraform-powered AWS EC2 provisioning and deployment

***

## 📦 Prerequisites

Before proceeding, ensure you have the following installed:

- [Git](https://git-scm.com/)
- [Node.js \& npm](https://nodejs.org/) (for local dev)
- [Docker \& Docker Compose](https://docs.docker.com/)
- [Terraform](https://developer.hashicorp.com/terraform/install)
- An **AWS account** with IAM access to create infrastructure

***

## 🛠️ Setup \& Deployment Steps

### 1. Clone the Repository

```bash
git clone https://github.com/Bharathraj5002/Todo.git
cd Todo
```


***

### 2. Create Infrastructure on AWS with Terraform

Move into the Terraform directory:

```bash
cd todo/terraform
```

Run Terraform commands:

```bash
terraform init    # Initialize Terraform
terraform plan    # Preview infrastructure changes
terraform apply   # Create AWS infrastructure
```

> After `terraform apply`, a private key file `todo.pem` will be created in your local machine.

***

### 3. Connect to the EC2 Instance

Change permissions and SSH into the instance:

```bash
chmod 400 todo.pem
ssh -i todo.pem ubuntu@<EC2_PUBLIC_IP>
```


***

### 4. Set Up Application on EC2

#### (a) Create a `docker-compose.yml`

On the EC2 instance, create a new `docker-compose.yml` file and copy the content from your local repository’s `docker-compose.yml` file.

#### (b) Create a `.env` File

In the same directory, create a `.env` file with the following environment variables:

```env
MONGODB_USERNAME=max
MONGODB_PASSWORD=secret
REACT_APP_API_URL=http://<EC2_PUBLIC_IP>:8080
```


***

### 5. Run the Application with Docker Compose

From inside the EC2 instance:

```bash
docker compose up -d
```

This will build the images, start the containers, and deploy the services.

***

### 6. Access the Application

- Open your browser
- Visit:

```
http://<EC2_PUBLIC_IP>:80
```


That’s your deployed **Todo application** 🎉

***

## 📂 Project Structure

```
Todo/
│── frontend/            # React frontend app
│── backend/             # Node.js backend app
│── docker-compose.yml   # Docker orchestration
│── .env                 # env file
│── terraform/           # Infrastructure-as-Code configs
    ├── main.tf
    ├── variables.tf
    └── outputs.tf
```


***

## 📘 Notes

- The **MongoDB credentials** are managed via `.env` file. (Default: `max/secret`)
- In production, sensitive data should be stored in AWS Secrets Manager or parameter store.
- Ensure your AWS IAM user has enough permissions (EC2, VPC, Security Groups, Key Pairs).

***

## ✅ Summary Deployment Flow

1. Clone repo → Move to `/todo/terraform`
2. Run `terraform init`, `plan`, and `apply` → Creates EC2 + `todo.pem`
3. SSH into EC2 using `todo.pem`
4. Copy and configure `docker-compose.yml` + `.env`
5. Run `docker compose up -d` on EC2
6. Access via `http://<EC2_PUBLIC_IP>:80`

***

## 🖥️ Local Development (Optional)

To run locally with Docker (without AWS):

```bash
docker compose up
```

Access at:

```
http://localhost:80   # React frontend
http://localhost:8080   # Node backend
```


***

## 🙌 Author

Developed by **Bharathraj**
Feel free to contribute or open issues if you find bugs 🚀

***
