//
//  FocusArea.swift
//  healthtracker
//
//  Created by wanderhoward on 12/6/26.
//

/// 부위. 루틴의 교정 부위와 운동의 주 부위에 함께 쓴다. FocusAreas.json의 항목이며 code가 식별자다.
nonisolated struct FocusArea: Equatable, Identifiable {
    let code: String     // 예: ILIOPSOAS, GLUTE, LUMBAR_STABILITY
    let name: String     // 화면에 보이는 이름

    var id: String { code }
}
