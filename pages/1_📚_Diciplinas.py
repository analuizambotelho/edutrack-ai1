import streamlit as st 

st.set_page_config(page_title = 'Diciplinas',
                    page_icon = '📚')

st.title('Gestão de Disciplinas')

tab_lista, tab_novo = st.tabs(['📋 Listar', 
                               '➕ Nova Disciplina'] )

with tab_novo:
    st.subheader('Cadastrar Nova Disciplina')
    with st.form('form_disciplina'):
        nome = st.text_input('Nome da Disciplina:')
        professor = st.text_input('Nome do Professor:')
        dia_semama = st.selectbox('Dia da aula:',
                                ['Seg', 'Ter', 'Qua', 'Qui', 
                                 'Sex', 'Sáb', ])
        submitted = st.form_submit_button('Salvar')
        if submitted:
            st.success(f'Disciplina "{nome}" cadastrada com sucesso!')
with tab_lista:
    st.info('A conexão com o xano virá na Tarefa 13.')
    st.dataframe([
        {'Nome': 'Python Basics', 'Professor': 'Oriel', 'Dia': 'Seg'},
        {'Nome': 'No-Code Advanced', 'Professor': 'Giuliano', 'Dia': 'Qui'},
        ], use_container_width=True)