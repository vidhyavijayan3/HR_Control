import { Routes, Route } from 'react-router-dom';
import { Container, Typography, Box } from '@mui/material';

function App() {
  return (
    <Container>
      <Box sx={{ my: 4 }}>
        <Typography variant="h2" component="h1" gutterBottom>
          HR Dashboard
        </Typography>
        <Typography variant="h5" component="h2" gutterBottom>
          Welcome to the HR Management System
        </Typography>
        <Typography variant="body1">
          This application is currently under development.
        </Typography>
      </Box>
      <Routes>
        <Route path="/" element={<div>Home Page</div>} />
      </Routes>
    </Container>
  );
}

export default App;