## 🚀 Cloud-Native Serverless Portfolio Site & CI/CD Pipeline

This project involved designing, building, and deploying a modern, secure, and scalable website (`cwcv.cswportfol.io`) to host my CV, moving beyond traditional hosting to utilize a **fully serverless architecture** on **Microsoft Azure**. It demonstrates proficiency in cloud services, infrastructure as code concepts, continuous integration/continuous deployment (CI/CD), and API development.

---

### 🌐 Architectural Highlights

The solution leverages multiple Azure services to ensure **high availability, performance, and security**.

* **Static Site Hosting (Serverless):**
    * **HTML/CSS** assets are hosted directly in **Azure Blob Storage** with the static website feature enabled.
    * A **Custom Domain Name** (`cwcv.cswportfol.io`) is configured with a DNS record pointing directly to the storage endpoint.
* **Global Content Delivery Network (CDN):**
    * **Azure Front Door** is implemented as a global entry point, providing a **Content Delivery Network (CDN)** for fast content caching and a Web Application Firewall (WAF) for enhanced **reliability and security**.
* **Visitor Counter API (Serverless Function):**
    * A custom **Azure Function (Python)** serves as a lightweight API backend. 

    * This function handles the visitor count logic:
        1.  Receives an HTTP request.
        2.  Accesses a **Cosmos DB** (NoSQL database).
        3.  **Increments** the counter by +1.
        4.  **Retrieves** and returns the latest count to the frontend.

---

### 🛠️ DevOps & Automation (CI/CD Pipeline)

A robust **CI/CD pipeline** was an essential part of the project.

* **Version Control:** Project code (specifically the Python Azure Function) is managed via **GitHub**.
* **Continuous Integration (CI) and Testing:**
    * Any code changes trigger a pipeline that runs comprehensive tests.
    * **Cypress** end-to-end (E2E) tests are used to validate the API, ensuring the function returns **expected values** and correctly interacts with Cosmos DB before deployment.
* **Continuous Deployment (CD):**
    * Only upon successful completion of all tests are the changes automatically deployed to the live Azure environment, ensuring the production site remains stable.

---

### ⭐ Key Learnings & Skills Demonstrated

This project was a significant learning curve, requiring the planning and integration of multiple complex services.

* **Cloud Architecture:** Designing and implementing a multi-service, **cost-effective**, serverless solution on Azure.
* **DevOps:** Implementing a robust CI/CD workflow from **GitHub** to **Azure**.
* **Serverless Computing:** Practical use of **Azure Functions** for API creation and **Azure Storage** for static hosting.
* **Database Management:** Integration with **Cosmos DB** for persistent, scalable data storage.
* **Security & Networking:** Configuration of **Azure Front Door/CDN** for global performance, security, and custom domain management.

This project took several weeks to properly plan and implement, marking my first end-to-end, multi-tool cloud deployment.