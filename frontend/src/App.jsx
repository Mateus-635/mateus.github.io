import { Routes, Route } from "react-router-dom"

import { AuthProvider } from "./context/AuthContext.jsx"
import StageSelect from "./components/StageSelect.jsx"
import ProtectedRoute from "./components/ProtectedRoute.jsx"
import AdminLayout from "./components/AdminLayout.jsx"
import PublicLayout from "./components/PublicLayout.jsx"

import Login from "./pages/Login.jsx"
import AdminMaterias from "./pages/AdminMaterias.jsx"
import AdminProfessores from "./pages/AdminProfessores.jsx"

import LogicaBackend from "./pages/LogicaBackend.jsx"
import BancoDeDados from "./pages/BancoDeDados.jsx"
import DesenvolvimentoApi from "./pages/DesenvolvimentoApi.jsx"
import RevisaoBackend from "./pages/RevisaoBackend.jsx"
import InteracaoApi from "./pages/InteracaoApi.jsx"
import ProjetoFrontend from "./pages/ProjetoFrontend.jsx"
import ProjetoBackend from "./pages/ProjetoBackend.jsx"
import TesteFrontend from "./pages/TesteFrontend.jsx"

import WilyCastle from "./pages/WilyCastle.jsx"
import Linguagens from "./pages/Linguagens.jsx"
import CienciasHumanas from "./pages/CienciasHumanas.jsx"
import CienciasNatureza from "./pages/CienciasNatureza.jsx"
import Matematica from "./pages/Matematica.jsx"

import "./App.css"

const App = () => {
  return (
    <AuthProvider>
      <Routes>
        <Route path="/login" element={<Login />}/>

        <Route
          element={
            <ProtectedRoute>
              <AdminLayout />
            </ProtectedRoute>
          }
        >
          <Route path="/admin/professores" element={<AdminProfessores />} />
          <Route path="/admin/materias" element={<AdminMaterias />} />
        </Route>

        <Route element={<PublicLayout />}>
          <Route
            path="/"
            element={<StageSelect/>}
          />
          <Route path="/logica-backend" element={<LogicaBackend />} />
          <Route path="/banco-de-dados" element={<BancoDeDados />} />
          <Route path="/desenvolvimento-api" element={<DesenvolvimentoApi />} />
          <Route path="/revisao-backend" element={<RevisaoBackend />} />
          <Route path="/interacao-api" element={<InteracaoApi />} />
          <Route path="/projeto-frontend" element={<ProjetoFrontend />} />
          <Route path="/projeto-backend" element={<ProjetoBackend />} />
          <Route path="/teste-frontend" element={<TesteFrontend />} />

          <Route path="/wily-castle" element={<WilyCastle />} />
          <Route path="/linguagens" element={<Linguagens />} />
          <Route path="/ciencias-humanas" element={<CienciasHumanas />} />
          <Route path="/ciencias-natureza" element={<CienciasNatureza />} />
          <Route path="/matematica" element={<Matematica />} />
        </Route>
      </Routes>
    </AuthProvider>
  )
}

export default App