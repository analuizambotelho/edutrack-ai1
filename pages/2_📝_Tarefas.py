import streamlit as st

st.title('Minhaa Tarefas')

col1, col2 = st.columns([3,1])

with col1:
    search = st.text_input('🔍 Buscar Tarefas...',
                           placeholder='Ex. Estudar pandas')
    
with col2:
    filtro = st.selectbox('Status', ['Todas', 'Pendentes', 'Concluídas'])

st.markdown('---')

with st.expander('📌 Tarefa 01: Configuração do ambiente (clique para ver)',
                 expanded=True):
    st.write('**Disciplina:** Innovation Lab')
    st.write('**Prazo:** 20/02/2026')
    st.checkbox('Marcar como Concluída', value = True)