//
//  SectionKind.swift
//  healthtracker
//
//  Created by wanderhoward on 12/6/26.
//

/// 구간 종류 (워밍업, 메인, 유산소, 마무리, 매일 습관). SectionKinds.json의 항목이며 code가 식별자다.
nonisolated struct SectionKind: Equatable, Identifiable {
    let code: String     // 예: WARMUP, MAIN, COOLDOWN
    let name: String     // 화면에 보이는 이름

    var id: String { code }
}
