<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String navCtx = request.getContextPath();
    String currentUri = request.getRequestURI();
%>
<style>
    .hopital-navbar {
        background-color: #ffffff;
        border-radius: 14px;
        padding: 12px 20px;
        box-shadow: 0 6px 20px rgba(2, 132, 199, 0.07);
        border-top: 5px solid #0284c7;
        border-bottom: 1px solid #e2e8f0;
        display: flex;
        align-items: center;
        justify-content: space-between;
        flex-wrap: wrap;
        gap: 14px;
        margin-bottom: 20px;
    }

    .hopital-brand {
        display: inline-flex;
        align-items: center;
        gap: 10px;
        text-decoration: none;
        color: #0369a1;
        font-weight: 700;
        font-size: 1.05rem;
    }

    .hopital-brand-badge {
        width: 34px;
        height: 34px;
        border-radius: 8px;
        background-color: #f0f9ff;
        color: #10b981;
        border: 1px solid #bae6fd;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        flex-shrink: 0;
    }

    .hopital-nav-links {
        display: flex;
        align-items: center;
        flex-wrap: wrap;
        gap: 8px;
    }

    .hopital-nav-link {
        text-decoration: none;
        color: #1e293b;
        font-size: 0.9rem;
        font-weight: 600;
        padding: 8px 13px;
        border-radius: 8px;
        transition: all 0.2s ease;
        white-space: nowrap;
    }

    .hopital-nav-link:hover {
        background-color: #f0f9ff;
        color: #0369a1;
    }

    .hopital-nav-link.active {
        background-color: #10b981;
        color: #ffffff;
    }

    @media (max-width: 768px) {
        .hopital-navbar {
            flex-direction: column;
            align-items: flex-start;
        }
    }
</style>

<nav class="hopital-navbar">
    <a href="<%= navCtx %>/patients" class="hopital-brand">
        <span class="hopital-brand-badge">
            <svg width="18" height="18" viewBox="0 0 24 24" fill="currentColor">
                <path d="M19 3H5c-1.1 0-2 .9-2 2v14c0 1.1.9 2 2 2h14c1.1 0 2-.9 2-2V5c0-1.1-.9-2-2-2zm-2 10h-4v4h-2v-4H7v-2h4V7h2v4h4v2z"/>
            </svg>
        </span>
        <span>Hopital</span>
    </a>

    <div class="hopital-nav-links">
        <a href="<%= navCtx %>/patients"
           class="hopital-nav-link <%= currentUri.contains("/patient") ? "active" : "" %>">
            Patients
        </a>
        <a href="<%= navCtx %>/medecins"
           class="hopital-nav-link <%= currentUri.contains("/medecin") ? "active" : "" %>">
            Medecins
        </a>
        <a href="<%= navCtx %>/etablissementMedicals"
           class="hopital-nav-link <%= currentUri.contains("/etablissementMedical") ? "active" : "" %>">
            Etablissement Medical
        </a>
        <a href="<%= navCtx %>/medicaments"
           class="hopital-nav-link <%= currentUri.contains("/medicament") ? "active" : "" %>">
            Medicaments
        </a>
        <a href="<%= navCtx %>/consultations"
           class="hopital-nav-link <%= currentUri.contains("/consultation") ? "active" : "" %>">
            Consultations
        </a>
        <a href="<%= navCtx %>/ordonnances"
           class="hopital-nav-link <%= currentUri.contains("/ordonnance") ? "active" : "" %>">
            Ordonnances
        </a>
    </div>
</nav>