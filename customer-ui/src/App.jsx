import { BrowserRouter, Routes, Route } from "react-router-dom";

import CustomerHomePage from "./pages/CustomerHomePage";
import JourneyPage from "./pages/JourneyPage";
import DriverPage from "./pages/DriverPage";

function App() {
  return (
    <BrowserRouter>
      <Routes>
        <Route path="/" element={<CustomerHomePage />} />
        <Route path="/customer" element={<CustomerHomePage />} />

        <Route path="/journey/:journeyId" element={<JourneyPage />} />

        <Route path="/driver" element={<DriverPage />} />
      </Routes>
    </BrowserRouter>
  );
}

export default App;
