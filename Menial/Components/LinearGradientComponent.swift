//
//  LinearGradientComponent.swift
//  Menial
//
//  Created by Tufan Cakir on 25.12.26.
//

enum LinearGradientComponent {

    static let snippets: [CodeSnippet] = [

        CodeSnippet(
            id: "linearGradient",
            code: #"""
                LinearGradient(gradient: Gradient(colors: [.black, .white]), startPoint: .top, endPoint: .bottom)
                """#
        ),
        CodeSnippet(
            id: "radialGradient",
            code: #"""
                RadialGradient(gradient: Gradient(colors: [.white, .black]), center: .center, startRadius: 5, endRadius: 500)
                """#
        ),
        CodeSnippet(
            id: "angularGradient",
            code: #"""
                AngularGradient(gradient: Gradient(colors: [.black, .white]), center: .center)
                """#
        ),
        CodeSnippet(
            id: "ellipticalGradient",
            code: #"""
                EllipticalGradient(colors:[.white, .black], center: .center, startRadiusFraction: 0.0, endRadiusFraction: 0.5)
                """#
        ),
    ]
}
