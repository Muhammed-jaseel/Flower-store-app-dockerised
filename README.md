# Flower Store Application

This project is a React-based flower store application with a Node.js backend and a MongoDB database, fully containerized using Docker.

## Project Structure and Docker Architecture

The project mimics a typical full-stack architecture where the frontend and backend are tightly integrated for deployment while maintaining separation during development.

### 1. Dockerfile (Multi-Stage Build)

The `Dockerfile` uses a **multi-stage build** process to optimize the final image size and security.

*   **Stage 1: `client-build`**
    *   Uses `node:14-alpine` to install dependencies and build the React frontend (`flowers-store`).
    *   Generates static assets (HTML, CSS, JS) in the `build` directory.
*   **Stage 2: Final Image**
    *   Uses `node:16-alpine` for the runtime environment.
    *   Sets up the Node.js backend (`Server`).
    *   **Crucial Step**: Copies the built React assets from Stage 1 into the server's `public` directory.
    *   Exposes port `5000` and starts the Node.js server.

This approach means you only deploy a single container that serves both the API and the frontend static files.

### 2. Docker Compose (`docker-compose.yml`)

Docker Compose orchestrates the application and its database dependency.

*   **Services**:
    *   **`app`**: The main application container built from the `Dockerfile`.
        *   **Ports**: Maps host port `5000` to container port `5000`.
        *   **Environment**: Sets `DB_CONNECTION` to connect to the `mongo` service and `NODE_ENV` to `development`.
        *   **Depends_on**: Ensures `mongo` starts before the app.
    *   **`mongo`**: A standard MongoDB container (`mongo:4.4`).
        *   **Volumes**: Uses a named volume `mongo-data` to persist database records locally. This ensures data survives even if you remove the containers.

## How to Run

1.  **Prerequisites**: Ensure you have Docker and Docker Compose installed.
2.  **Build and Run**:
    Execute the following command in the project root:

    ```bash
    docker-compose up --build
    ```

    *   `--build`: Forces a rebuild of the image (useful if you changed code).
    *   Remove it (`docker-compose up`) for subsequent runs to use the cached image.

3.  **Access the Application**:
    Open your browser and navigate to:
    [http://localhost:5000](http://localhost:5000)

## Technical Highlights

*   **Single Port Deployment**: The Node.js server handles both API requests and serving the React frontend, simplifying deployment.
*   **Data Persistence**: The `mongo-data` volume ensures that your flower data remains safe between restarts.
*   **Internal Networking**: The app connects to the database using the hostname `mongo` (defined in `docker-compose.yml`), so you don't need to manage IP addresses.
