// ============================================
// PROJETO 1: PROGRAMAÇÃO ORIENTADA A OBJETOS
// Swift OOP - Playground
// ============================================

import Foundation

class Veiculo {
    // Propriedades
    var marca: String
    var velocidade: Double = 0.0
    
    // Inicializador
    init(marca: String) {
        self.marca = marca
    }
    
    // Método
    func acelerar() {
        velocidade += 20
        print("🚗 \(marca) acelerou para \(velocidade) km/h")
    }
    
    func frear() {
        velocidade = max(0, velocidade - 20)
        print("🛑 \(marca) freou para \(velocidade) km/h")
    }
}

class Carro: Veiculo {
    var numPortas: Int
    
    init(marca: String, portas: Int) {
        self.numPortas = portas
        super.init(marca: marca)
    }
    
    func abrirPortaMalas() {
        print("🚙 Porta-malas do \(marca) aberto!")
    }
}

class Moto: Veiculo {
    var temSidecar: Bool = false
    
    func empinar() {
        print("🏍️ \(marca) empiou!")
    }
}

enum Direcao {
    case esquerda
    case direita
    case reto
    case reversa
}

enum ResultadoOperacao {
    case sucesso(mensagem: String)
    case erro(codigo: Int, descricao: String)
    case aguardando
}

enum StatusVeiculo {
    case parado
    case emMovimento(velocidade: Double)
    case avariado(motivo: String)
}

struct Coordenada {
    var latitude: Double
    var longitude: Double
    
    func distancia(ate: Coordenada) -> Double {
        let deltaLat = latitude - ate.latitude
        let deltaLon = longitude - ate.longitude
        return sqrt(deltaLat * deltaLat + deltaLon * deltaLon)
    }
}

struct Tanque {
    var capacidadeMaxima: Double
    var nivelAtual: Double
    
    var percentual: Double {
        return (nivelAtual / capacidadeMaxima) * 100
    }
    
    mutating func consumir(_ quantidade: Double) {
        nivelAtual = max(0, nivelAtual - quantidade)
    }
    
    mutating func recarregar() {
        nivelAtual = capacidadeMaxima
    }
}

// Função simples
func calcularVelocidadeMedia(distancia: Double, tempo: Double) -> Double {
    guard tempo > 0 else { return 0 }
    return distancia / tempo
}

// Closure
let dobro = { (numero: Int) -> Int in
    return numero * 2
}

// Closure com type inference
let triplo = { (n: Int) in n * 3 }

// Closure com shorthand
let filtrarPares: ([Int]) -> [Int] = { numeros in
    numeros.filter { $0 % 2 == 0 }
}

var listaVeiculos: [Veiculo] = []
var dicionarioVeiculos: [String: Veiculo] = [:]
var contagemVeiculos: Set<String> = []
var mapaLocalizacoes: [String: Coordenada] = [:]

func processarResultado(_ resultado: ResultadoOperacao) {
    switch resultado {
    case .sucesso(let msg):
        print("✅ Sucesso: \(msg)")
    case .erro(let cod, let desc):
        print("❌ Erro \(cod): \(desc)")
    case .aguardando:
        print("⏳ Aguardando...")
    }
}

func processarStatus(_ status: StatusVeiculo) {
    switch status {
    case .parado:
        print("🔴 Veículo parado")
    case .emMovimento(let vel):
        print("🟢 Em movimento a \(vel) km/h")
    case .avariado(let motivo):
        print("⚠️ Avariado: \(motivo)")
    }
}

func dirigir(direcao: Direcao) {
    switch direcao {
    case .esquerda:
        print("↙️ Virando para esquerda")
    case .direita:
        print("↗️ Virando para direita")
    case .reto:
        print("➡️ Indo em frente")
    case .reversa:
        print("⬅️ Marcha ré")
    }
}

enum ErroVeiculo: Error {
    case semCombustivel
    case velocidadeMaximaAtingida
    case veiculoAvariado
}

func acelerarComSeguranca(_ veiculo: Veiculo, tanque: Tanque) throws {
    if tanque.nivelAtual <= 0 {
        throw ErroVeiculo.semCombustivel
    }
    
    if veiculo.velocidade >= 200 {
        throw ErroVeiculo.velocidadeMaximaAtingida
    }
    
    veiculo.acelerar()
}

print("========== PROJETO 1: OOP ==========\n")

// --- Criando Veículos ---
print("--- 🚗 Criando Veículos ---")
let meuCarro = Carro(marca: "Tesla", portas: 4)
let minhaMotor = Moto(marca: "Harley Davidson")
minhaMotor.temSidecar = true

// --- Dirigindo ---
print("\n--- 🏎️ Dirigindo ---")
meuCarro.acelerar()
meuCarro.acelerar()
meuCarro.frear()
meuCarro.abrirPortaMalas()

minhaMotor.acelerar()
minhaMotor.empinar()

// --- Enums ---
print("\n--- 📊 Usando Enums ---")
let resultado = ResultadoOperacao.sucesso(mensagem: "Carro iniciado com sucesso")
processarResultado(resultado)

let status = StatusVeiculo.emMovimento(velocidade: 85.5)
processarStatus(status)

// --- Structs ---
print("\n--- 📍 Usando Structs ---")
let saopaulo = Coordenada(latitude: -23.5505, longitude: -46.6333)
let riodejaneiro = Coordenada(latitude: -22.9068, longitude: -43.1729)
let distancia = saopaulo.distancia(ate: riodejaneiro)
print("Distância SP → RJ: \(String(format: "%.2f", distancia))°")

var tanque = Tanque(capacidadeMaxima: 60, nivelAtual: 60)
print("Tanque: \(String(format: "%.0f", tanque.percentual))% cheio")
tanque.consumir(20)
print("Após consumo: \(String(format: "%.0f", tanque.percentual))% cheio")

// --- Closures ---
print("\n--- 🔄 Usando Closures ---")
print("Dobro de 5: \(dobro(5))")
print("Triplo de 4: \(triplo(4))")
let pares = filtrarPares([1, 2, 3, 4, 5, 6, 7, 8])
print("Números pares: \(pares)")

// --- Coleções ---
print("\n--- 📦 Usando Coleções ---")
listaVeiculos.append(meuCarro)
listaVeiculos.append(minhaMotor)
dicionarioVeiculos["carro"] = meuCarro
dicionarioVeiculos["moto"] = minhaMotor
contagemVeiculos.insert("Tesla")
contagemVeiculos.insert("Harley")
print("Veículos na lista: \(listaVeiculos.count)")
print("Dicionário: \(dicionarioVeiculos.keys)")
print("Contagem (Set): \(contagemVeiculos.count)")

// --- Controle de Fluxo ---
print("\n--- 🎛️ Controle de Fluxo ---")
dirigir(direcao: .esquerda)
dirigir(direcao: .reto)
dirigir(direcao: .direita)

// --- Cálculos ---
print("\n--- 📐 Cálculos ---")
let velocidadeMedia = calcularVelocidadeMedia(distancia: 100, tempo: 1.5)
print("Velocidade média: \(String(format: "%.2f", velocidadeMedia)) km/h")

// --- Tratamento de Erros ---
print("\n--- ⚠️ Tratamento de Erros ---")
do {
    try acelerarComSeguranca(meuCarro, tanque: tanque)
    print("Aceleração bem-sucedida!")
} catch ErroVeiculo.semCombustivel {
    print("❌ Sem combustível!")
} catch ErroVeiculo.velocidadeMaximaAtingida {
    print("❌ Velocidade máxima atingida!")
} catch {
    print("❌ Erro desconhecido!")
}

print("\n========== FIM DO PROJETO 1 ==========")
