import axios from 'axios';

const API_URL = import.meta.env.VITE_API_URL || 'http://localhost:8000';

export interface Task {
  id: number;
  title: string;
  description?: string;
  completed: boolean;
}

export const getTasks = () => axios.get<Task[]>(`${API_URL}/tasks/`);
export const createTask = (task: { title: string, description?: string }) => axios.post<Task>(`${API_URL}/tasks/`, task);
export const updateTask = (id: number, task: Partial<Task>) => axios.put<Task>(`${API_URL}/tasks/${id}`, task);
export const deleteTask = (id: number) => axios.delete(`${API_URL}/tasks/${id}`);
