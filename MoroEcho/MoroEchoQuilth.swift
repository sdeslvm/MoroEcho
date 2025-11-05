import Foundation
import SwiftUI

struct MoroEchoEntryScreen: View {
    @StateObject private var loader: MoroEchoWebLoader

    init(loader: MoroEchoWebLoader) {
        _loader = StateObject(wrappedValue: loader)
    }

    var body: some View {
        ZStack {
            MoroEchoWebViewBox(loader: loader)
                .opacity(loader.state == .finished ? 1 : 0.5)
            switch loader.state {
            case .progressing(let percent):
                MoroEchoProgressIndicator(value: percent)
            case .failure(let err):
                MoroEchoErrorIndicator(err: err)  // err теперь String
            case .noConnection:
                MoroEchoOfflineIndicator()
            default:
                EmptyView()
            }
        }
    }
}

private struct MoroEchoProgressIndicator: View {
    let value: Double
    var body: some View {
        GeometryReader { geo in
            MoroEchoLoadingOverlay(progress: value)
                .frame(width: geo.size.width, height: geo.size.height)
                .background(Color.black)
        }
    }
}

private struct MoroEchoErrorIndicator: View {
    let err: String  // было Error, стало String
    var body: some View {
        Text("Ошибка: \(err)").foregroundColor(.red)
    }
}

private struct MoroEchoOfflineIndicator: View {
    var body: some View {
        Text("Нет соединения").foregroundColor(.gray)
    }
}
