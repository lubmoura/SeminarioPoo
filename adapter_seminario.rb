class ProcessadorXML
    def processar_dados_xml(dados_xml)
     puts "n--- CHAMADA LEGADA (Adaptee) ---"
     puts "Entrada [XML]: #{dados_xml}"

     #Simulação da logica de processamento
     resultado_interno = "ID-#{dados_xml}"

     puts "Saída [Interna]: #{resultado_interno}"
     puts "-------------------------------------\n"

     return resultado_interno
    end
end

#------------------------------------------
# 2,cliente (quem usa o target - so espera o json)

class Cliente
#O cliente só espera que o objeto 'processador' responda ao método 'processar_json' (Duck Typing).
    def executar_processamento(processador, dados)
     puts "CLIENTE: Iniciando comunicação, enviado dados em formato JSON..."
     
     #Chama o metodo target esperado: processar_json
     resultado = processador.processar_json(dados)


    puts "\nCLIENTE: Processamento concluído. Resultado final: #{resultado}"
    end
end 

#3 o adapter  ( a ponte/ tradutor converte json para xml)
class AdaptadorXMLParaJSON
# 1. O Adapter armazena uma instância do Adaptee (Composição)
    def initialize(processador_xml)
    @processador_xml = processador_xml
    end

# 2. O Adapter implementa o método Target que o cliente espera
    def processar_json(dados_json)
        puts "ADAPTER: Iniciando conversão de interface..."
       # --- Passo 1: Tradução de JSON (Target) para XML (Adaptee) ---
    # Convertendo uma string simples de JSON em uma tag XML básica.
     dados_xml = "<data>#{dados_json.gsub(/[{}]/, '').gsub(':', '=')}</data>"

     puts "ADAPTER: Dados convertido para XML. Chamando o código legado..."
     # --- Passo 2: Chamada ao Adaptee ---
    # O Adapter chama o método incompatível com o dado já traduzido

    resultado_interno = @processador_xml.processar_dados_xml(dados_xml)

    #-- Passo 3: Re-Tradução do Resultado (Opcional) ---
    # Converte o resultado do Adaptee de volta para um formato JSON simples
    resultado_json = "{ \"status\": \"sucesso\", \"retorno_id\": \"#{resultado_interno}\" }"


    puts "ADAPTER: Retornando resultado ao Cliente."
    return resultado_json
  end
end

    # ----------------------------------------------------
    # 4. EXECUÇÃO PRINCIPAL (Onde a Demonstração Acontece)
    # ----------------------------------------------------

    # Dados de entrada no novo formato que o Cliente usa
    dados_de_entrada = 'nome: "Seminario", padrao: "Adapter"'

    puts "\n======================================================="
    puts "DEMONSTRAÇÃO: PADRÃO ADAPTER EM RUBY"
    puts "=======================================================\n"

    # A. Criar o objeto incompatível (O Legado)
    processador_legado = ProcessadorXML.new

    # B. Criar o Adaptador, entregando o objeto incompatível a ele
    adaptador = AdaptadorXMLParaJSON.new(processador_legado)

    # C. Criar o Cliente
    cliente = Cliente.new

    # D. O Cliente usa o Adaptador
    # O cliente está usando um processador de XML, mas ele NEM SABE!
    cliente.executar_processamento(adaptador, dados_de_entrada)

    puts "\n======================================================="
    puts "DEMONSTRAÇÃO FINALIZADA"
    puts "======================================================="
