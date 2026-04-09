# Simple Shopping Website

A basic shopping website built with HTML, CSS, and JavaScript.

## Features

- Product listing
- Add to cart functionality
- View cart with total
- Simple checkout

## How to Run

Open `index.html` in your web browser.

For a local server, you can use Python (if installed):

```bash
python -m http.server 8000
```

Then open http://localhost:8000 in your browser.

## Files

- `index.html`: Main HTML structure
- `styles.css`: Styling
- `script.js`: JavaScript for cart functionality

# 🛒 E-kart: Simple Shopping Website

A high-performance, responsive static shopping website hosted on **Amazon S3** using **Terraform (IaC)**. [cite_start]This project demonstrates modern AWS infrastructure practices, including granular S3 Public Access Blocks and JSON Bucket Policies, moving away from legacy ACLs[cite: 7, 8, 9].

## 📸 Website Preview

![E-kart Homepage]
*Live preview of the E-kart shopping interface and product grid.*
![alt text](image.png)
---

## 🏗️ Architecture & Features

This project utilizes a modern AWS S3 stack to host static content securely and efficiently:

* [cite_start]**Infrastructure as Code**: Managed entirely via Terraform for reproducibility[cite: 12].
* [cite_start]**Modern Security**: Implements `aws_s3_bucket_public_access_block` to explicitly manage public exposure[cite: 7].
* [cite_start]**Granular Permissions**: Uses a JSON Bucket Policy for `s3:GetObject` access instead of deprecated object-level ACLs[cite: 9].
* [cite_start]**Static Hosting**: Configured with `index.html` as the entry point and `error.html` for custom 404 handling[cite: 10].
* **Responsive UI**: A mobile-friendly product grid featuring dynamic cart logic powered by Vanilla JavaScript.

---

## 📂 File Structure

| File | Description |
| :--- | :--- |
| `main.tf` | [cite_start]Defines S3 bucket, security policies, and hosting logic[cite: 7, 8, 9, 10]. |
| `index.html` | The main shopping interface with product listings. |
| `styles.css` | Modern CSS with flexbox and grid layouts. |
| `script.js` | Functional cart logic and UI interactions. |
| `providers.tf` | [cite_start]Configures the AWS provider and region settings[cite: 12]. |
| `output.tf` | [cite_start]Exports the final S3 Website Endpoint URL[cite: 11]. |

---

## 🚀 Deployment

1.  **Initialize Terraform**:
    [cite_start]Downloads the necessary AWS providers[cite: 12].
    ```bash
    terraform init
    ```

2.  **Plan the Infrastructure**:
    Preview the changes before they are applied.
    ```bash
    terraform plan
    ```

3.  **Apply Configuration**:
    Deploy the bucket and upload your files[cite: 7, 10].
    ```bash
    terraform apply
    ```

4.  **Access Your Site**:
    Retrieve the URL from the terminal output[cite: 11]:
    ```bash
    # Example Output
    websiteendpoint = "my-first-tf-bucket-10042026.s3-website-us-east-1.amazonaws.com"
    ```

---

## ⚠️ Important Configuration Notes

* [cite_start]**MIME Types**: Ensure `content_type` is correctly set in `main.tf` (`text/html`, `text/css`, `application/javascript`) to prevent browsers from downloading files instead of rendering them[cite: 10].
* [cite_start]**Naming**: S3 bucket names must be globally unique and cannot contain underscores[cite: 7].
* **Git Safety**: Always include `.terraform/` and `*.tfstate` in your `.gitignore` to avoid pushing large provider binaries or sensitive state data to GitHub.