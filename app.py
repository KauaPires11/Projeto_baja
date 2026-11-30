import streamlit as st
import psycopg2
import pandas as pd
import os

# Configuração da Página
st.set_page_config(page_title="Baja Knowledge Hub", page_icon="🏎️", layout="wide")

# Função de Conexão com o PostgreSQL
def get_connection():
  
    try:
        return psycopg2.connect(
            host=st.secrets["postgres"]["host"],
            database=st.secrets["postgres"]["database"],
            user=st.secrets["postgres"]["user"],
            password=st.secrets["postgres"]["password"],
            port=st.secrets["postgres"].get("port", 5432)
        )
    except Exception:
      
        return psycopg2.connect(
            host="localhost",
            database="projeto_baja_db",
            user="postgres",
            password="sua_senha"
        )

st.title("🏎️ Baja Knowledge Hub — Gestão de Conhecimento e Tarefas")
st.sidebar.title("Navegação")

menu = st.sidebar.selectbox("Escolha uma secção", [
    "Home / Visão Geral", 
    "Gestão de Membros e Subsistemas", 
    "Cronograma (Gantt) & Biblioteca", 
    "Transição (Handover) & Certificados"
])

conn = get_connection()

if menu == "Home / Visão Geral":
    st.subheader("Bem-vindo ao Sistema de Gestão de Conhecimento do Baja SAE")
    st.write("Este software centraliza o know-how técnico da equipa, controla o cronograma de projetos por subsistemas e gerencia a transição de membros (Handover) para salvaguardar a continuidade da equipa.")
    
  
    try:
        df_subs = pd.read_sql("SELECT * FROM SUBSISTEMAS", conn)
        st.markdown("### Subsistemas Registados")
        st.dataframe(df_subs, use_container_width=True)
    except Exception as e:
        st.error(f"Erro ao ligar à base de dados. Certifique-se de que os scripts DDL foram executados. Detalhe: {e}")

elif menu == "Gestão de Membros e Subsistemas":
    st.subheader("Gestão de Membros da Equipa")
    
    try:
        df_membros = pd.read_sql("""
            SELECT m.id_membro, m.nome, m.ra, m.cargo, s.nome_pasta AS subsistema, m.certificado_liberado 
            FROM MEMBRO m
            LEFT JOIN SUBSISTEMAS s ON m.id_subsistemas = s.id_subsistemas
        """, conn)
        st.dataframe(df_membros, use_container_width=True)
    except Exception as e:
        st.warning("Ainda não existem membros registados ou as tabelas não foram criadas.")

elif menu == "Cronograma (Gantt) & Biblioteca":
    st.subheader("Controle de Tarefas e Biblioteca Técnica")
    
    tab1, tab2 = st.tabs(["Cronograma de Tarefas", "Biblioteca de Documentos"])
    
    with tab1:
        st.markdown("### Tarefas do Projeto (Gantt)")
        try:
            df_tarefas = pd.read_sql("""
                SELECT t.id_tarefa, t.titulo, t.status, s.nome_pasta AS subsistema, m.nome AS responsavel
                FROM TAREFA_GANTT t
                LEFT JOIN SUBSISTEMAS s ON t.id_subsistemas = s.id_subsistemas
                LEFT JOIN MEMBRO m ON t.id_responsavel = m.id_membro
            """, conn)
            st.dataframe(df_tarefas, use_container_width=True)
        except Exception:
            st.info("Nenhuma tarefa encontrada.")
            
    with tab2:
        st.markdown("### Documentos Técnicos Publicados")
        try:
            df_docs = pd.read_sql("""
                SELECT d.titulo, d.tipo_documento, d.versao, m.nome AS autor, s.nome_pasta AS subsistema
                FROM DOCUMENTO_TECNICO d
                LEFT JOIN MEMBRO m ON d.id_autor = m.id_membro
                LEFT JOIN SUBSISTEMAS s ON d.id_subsistemas = s.id_subsistemas
            """, conn)
            st.dataframe(df_docs, use_container_width=True)
        except Exception:
            st.info("Nenhum documento registado.")

elif menu == "Transição (Handover) & Certificados":
    st.subheader("Processo de Transição e Liberação de Certificados")
    st.write("Aqui gerencia-se o repasse de conhecimento para membros que se vão desligar da equipa.")
    
    try:
        df_trans = pd.read_sql("SELECT * FROM TRANSICAO", conn)
        st.dataframe(df_trans, use_container_width=True)
    except Exception:
        st.info("Nenhum registo de transição encontrado.")

conn.close()
