# Task Manager - FastAPI & React

A modern task management application built with a FastAPI backend and a React (Vite) frontend.

## Project Structure

- `backend/`: FastAPI application with SQLite database and `.env` configuration.
- `frontend/`: React application using Tailwind CSS, Lucide icons, and `.env` configuration.

## Prerequisites

- Python 3.7+
- Node.js and npm (for frontend)

## Getting Started

### Backend Setup

1. The backend dependencies are already installed in the virtual environment.
2. Configuration is managed via `backend/.env`.
3. Run the backend using the VS Code task "Run Backend (FastAPI)" or manually:
   ```bash
   .venv/Scripts/python.exe -m uvicorn backend.main:app --reload
   ```
4. The API will be available at `http://localhost:8000`.

### Frontend Setup

1. Navigate to the `frontend` directory:
   ```bash
   cd frontend
   ```
2. Configuration is managed via `frontend/.env`.
3. Install dependencies:
   ```bash
   npm install
   ```
4. Start the development server:
   ```bash
   npm run dev
   ```
5. The frontend will be available at `http://localhost:5173`.

## Features

- Create, Read, Update, and Delete tasks.
- Responsive UI with Tailwind CSS.
- Real-time interaction with the backend API.
- Data persistence using SQLite.
