// ============================================
// PROJETO 2: PROGRAMAÇÃO ORIENTADA A PROTOCOLOS
// Swift POP - Playground
// ============================================

import Foundation

protocol Dirigivel {
    var velocidade: Double { get set }
    mutating func acelerar()
    mutating func frear()
}

protocol Localizavel {
    var posicao: (lat: Double, lon: Double) { get }
    func obterLocalizacao() -> String
}

protocol Recarregavel {
    var carga: Double { get set }
    mutating func recarregar()
}

protocol Identificavel {
    associatedtype ID
    var id: ID { get }
}

// Implementação padrão para todos que conformam ao protocolo
extension Dirigivel {
    mutating func parar() {
        print("🛑 Parando veículo...")
        self.frear()
    }
    
    func verificarVelocidade() -> String {
        return velocidade > 0 ? "🟢 Em movimento" : "🔴 Parado"
    }
    
    func obterStatus() {
        print("Status: \(verificarVelocidade()) a \(velocidade) km/h")
    }
}

extension Localizavel {
    func mostrarPosicao() {
        print("📍 Localização: \(obterLocalizacao())")
    }
}

struct CarroEletrico: Dirigivel, Localizavel, Recarregavel, Identificavel {
    typealias ID = UUID
    
    let id: UUID
    var marca: String
    var velocidade: Double = 0.0
    var carga: Double = 100.0
    var posicao: (lat: Double, lon: Double)
    
    mutating func acelerar() {
        velocidade = min(velocidade + 25, 200)
        carga -= 5
        print("⚡ \(marca) acelerou! Vel: \(velocidade) km/h | Carga: \(carga)%")
    }
    
    mutating func frear() {
        velocidade = max(velocidade - 25, 0)
        print("🔋 \(marca) freou! Vel: \(velocidade) km/h")
    }
    
    mutating func recarregar() {
        carga = 100.0
        print("🔌 \(marca) recarregado! Carga: 100%")
    }
    
    func obterLocalizacao() -> String {
        return "Lat: \(String(format: "%.4f", posicao.lat)), Lon: \(String(format: "%.4f", posicao.lon))"
    }
}

struct Bicicleta: Dirigivel, Localizavel {
    var marca: String
    var velocidade: Double = 0.0
    var posicao: (lat: Double, lon: Double)
    
    mutating func acelerar() {
        velocidade = min(velocidade + 15, 50)
        print("🚴 \(marca) pedalou mais forte! Vel: \(velocidade) km/h")
    }
    
    mutating func frear() {
        velocidade = max(velocidade - 15, 0)
        print("🚴 \(marca) freou! Vel: \(velocidade) km/h")
    }
    
    func obterLocalizacao() -> String {
        return "Lat: \(String(format: "%.4f", posicao.lat)), Lon: \(String(format: "%.4f", posicao.lon))"
    }
}

class Patinete: Dirigivel, Localizavel {
    var marca: String
    var velocidade: Double = 0.0
    var posicao: (lat: Double, lon: Double)
    
    init(marca: String, lat: Double, lon: Double) {
        self.marca = marca
        self.posicao = (lat, lon)
    }
    
    func acelerar() {
        velocidade = min(velocidade + 12, 40)
        print("🛴 \(marca) acelerou! Vel: \(velocidade) km/h")
    }
    
    func frear() {
        velocidade = max(velocidade - 12, 0)
        print("🛴 \(marca) freou! Vel: \(velocidade) km/h")
    }
    
    func obterLocalizacao() -> String {
        return "Lat: \(String(format: "%.4f", posicao.lat)), Lon: \(String(format: "%.4f", posicao.lon))"
    }
}

enum TipoCombustivel: String {
    case gasolina = "🔥 Gasolina"
    case diesel = "⛽ Diesel"
    case eletrico = "⚡ Elétrico"
}

struct Veiculo: Dirigivel {
    var tipo: TipoCombustivel
    var velocidade: Double = 0.0
    var combustivel: Double = 100.0
    
    mutating func acelerar() {
        velocidade = min(velocidade + 30, 180)
        combustivel -= 10
        print("🚗 Veículo \(tipo.rawValue) acelerou! Vel: \(velocidade) km/h | Combustível: \(combustivel)%")
    }
    
    mutating func frear() {
        velocidade = max(velocidade - 30, 0)
        print("🚗 Veículo freou! Vel: \(velocidade) km/h")
    }
}

struct Frota {
    var veiculos: [Dirigivel] = []
    var nome: String
    
    mutating func adicionarVeiculo(_ veiculo: Dirigivel) {
        veiculos.append(veiculo)
        print("✅ Veículo adicionado à frota \(nome)! Total: \(veiculos.count)")
    }
    
    mutating func acelerarTodos() {
        print("\n🚀 Acelerando TODOS os veículos da frota \(nome)...")
        for index in veiculos.indices {
            veiculos[index].acelerar()
        }
    }
    
    mutating func freiarTodos() {
        print("\n🛑 Freando TODOS os veículos da frota \(nome)...")
        for index in veiculos.indices {
            veiculos[index].frear()
        }
    }
    
    func verificarTodos() {
        print("\n📊 Status da frota \(nome):")
        for (idx, veiculo) in veiculos.enumerated() {
            print("  Veículo \(idx + 1): \(veiculo.verificarVelocidade())")
        }
    }
}

func dirigirVeiculo(_ veiculo: Dirigivel) {
    var mutableVeiculo = veiculo
    print("\n🎮 --- Dirigindo Veículo ---")
    mutableVeiculo.acelerar()
    mutableVeiculo.obterStatus()
    mutableVeiculo.frear()
    mutableVeiculo.parar()
}

func localizarDispositivo<T: Localizavel>(_ localizavel: T) {
    print("📍 Posição: \(localizavel.obterLocalizacao())")
}

func mostrarID<T: Identificavel>(_ identificavel: T) {
    print("🆔 ID: \(identificavel.id)")
}

func mostrarCompleto<T: Dirigivel & Localizavel>(_ veiculo: T) {
    print("Vel: \(veiculo.velocidade) km/h | Pos: \(veiculo.obterLocalizacao())")
}

protocol Armazenavel {
    associatedtype Conteudo
    var itens: [Conteudo] { get set }
    mutating func adicionar(_ item: Conteudo)
    func contar() -> Int
}

struct Garagem: Armazenavel {
    typealias Conteudo = Veiculo
    var itens: [Veiculo] = []
    
    mutating func adicionar(_ item: Veiculo) {
        itens.append(item)
        print("🏠 Veículo adicionado à garagem! Total: \(itens.count)")
    }
    
    func contar() -> Int {
        return itens.count
    }
}

print("========== PROJETO 2: POP ==========\n")

// --- Criando Veículos ---
print("--- 🚗 Criando Diferentes Veículos ---")
var carro = CarroEletrico(
    id: UUID(),
    marca: "Tesla Model 3",
    posicao: (lat: -23.5505, lon: -46.6333)
)
print("✓ Tesla criada")

var bike = Bicicleta(
    marca: "Caloi Elite",
    posicao: (lat: -23.5505, lon: -46.6333)
)
print("✓ Bicicleta criada")

var patinete = Patinete(
    marca: "Xiaomi Mi 3",
    lat: -23.5505,
    lon: -46.6333
)
print("✓ Patinete criado")

var veiculo = Veiculo(tipo: .gasolina)
print("✓ Carro a gasolina criado")

// --- Dirigindo Individualmente ---
print("\n--- 🏎️ Dirigindo Individualmente ---")
dirigirVeiculo(carro)
dirigirVeiculo(bike)
dirigirVeiculo(patinete)
dirigirVeiculo(veiculo)

// --- Mostrando Localizações ---
print("\n--- 📍 Localizações ---")
localizarDispositivo(carro)
localizarDispositivo(bike)
localizarDispositivo(patinete)

// --- Mostrando IDs ---
print("\n--- 🆔 Identificadores ---")
mostrarID(carro)

// --- Composição: Frota ---
print("\n--- 🚗 Composição: Criando Frota ---")
var frota = Frota(nome: "Frota Premium")
frota.adicionarVeiculo(carro)
frota.adicionarVeiculo(bike)
frota.adicionarVeiculo(patinete)
frota.adicionarVeiculo(veiculo)

frota.acelerarTodos()
frota.verificarTodos()
frota.freiarTodos()

// --- Garagem com Generics ---
print("\n--- 🏠 Usando Garagem (Generics) ---")
var garagem = Garagem()
garagem.adicionar(veiculo)
var veiculo2 = Veiculo(tipo: .diesel)
garagem.adicionar(veiculo2)
print("Total de veículos na garagem: \(garagem.contar())")

// --- Recarregando Tesla ---
print("\n--- 🔌 Recarregando ---")
carro.mostrarPosicao()
print("Carga antes: \(carro.carga)%")
carro.recarregar()
print("Carga depois: \(carro.carga)%")

// --- Extensões de Protocol em Ação ---
print("\n--- 🛑 Extensões de Protocol ---")
carro.obterStatus()
bike.obterStatus()
patinete.obterStatus()

// --- Comparação de Tipos ---
print("\n--- 🔍 Informações dos Veículos ---")
let veiculos: [Dirigivel] = [carro, bike, patinete, veiculo]
print("Total de veículos dirigíveis: \(veiculos.count)")

print("\n========== FIM DO PROJETO 2 ==========")
