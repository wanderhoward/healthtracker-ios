//
//  InputSetViewModelTests.swift
//  healthtrackerTests
//
//  Created by wanderhoward on 12/4/26.
//
import Testing
@testable import healthtracker

@MainActor
struct InputSetViewModelTests {
    @Test func 정상_입력이면_로그가_저장된다() {
        //    Given: 로테이션 A 세션과 A의 운동(예: 데드버그)을 선택한 ViewModel, reps 15, weight 10.0, painLevel 0
        //    When:  저장을 호출하면
        //    Then:  session.logs 개수가 1이고, errorMessage는 nil
    }

    @Test func 전체_목록에_없는_운동이면_에러_메시지를_남긴다() {
        //    Given: 어느 로테이션에도 없는 이름의 ExerciseDefinition을 선택한 ViewModel, 나머지 값은 정상
        //    When:  저장을 호출하면
        //    Then:  errorMessage가 "목록에 없는 운동"류 안내 문구로 채워지고, session.logs는 비어 있음
    }

    @Test func 다른_로테이션의_운동도_선택해서_저장할_수_있다() {
        //    Given: 로테이션 A 세션에서 로테이션 B에만 있는 운동을 선택한 ViewModel, 나머지 값은 정상
        //    When:  저장을 호출하면
        //    Then:  errorMessage는 nil이고, session.logs 개수가 1
    }

    @Test func 선택지는_모든_로테이션의_운동을_중복없이_포함한다() {
        //    Given: 로테이션 A 세션을 가진 ViewModel
        //    When:  선택 가능한 운동 목록을 조회하면
        //    Then:  모든 로테이션의 운동이 들어 있고, 같은 이름(예: 글루트 브릿지)이 한 번만 나옴
    }

    @Test func 음수_reps면_에러_메시지를_남긴다() {
        //    Given: 목록에 있는 운동이 선택된 상태에서 reps -1, 나머지 값은 정상
        //    When:  저장을 호출하면
        //    Then:  errorMessage가 음수 안내 문구로 채워지고, logs는 비어 있음
    }

    @Test func 통증이_10을_넘으면_에러_메시지를_남긴다() {
        //    Given: 목록에 있는 운동이 선택된 상태에서 painLevel 11, 나머지 값은 정상
        //    When:  저장을 호출하면
        //    Then:  errorMessage가 범위 초과 안내 문구로 채워지고, logs는 비어 있음
    }

    @Test(arguments: [(0, 0.0, 0), (1, 2.0, 10), (2, nil, nil)])
    func 경계값_입력은_저장에_성공한다(reps: Int, weight: Double?, painLevel: Int?) {
        //    Given: 목록에 있는 운동이 선택된 상태에서 허용되는 경계값 입력(reps, weight, painLevel)
        //    When:  저장을 호출하면
        //    Then:  errorMessage는 nil이고, logs 개수가 1
    }

    @Test func 에러_후_정상_입력으로_다시_저장하면_에러_메시지가_사라진다() {
        //    Given: 목록에 있는 운동이 선택된 상태에서 직전에 잘못된 입력(예: reps -1)으로 저장해 errorMessage가 채워진 상태
        //    When:  값을 정상으로 고치고 다시 저장하면
        //    Then:  errorMessage가 nil로 초기화되고, logs 개수가 1
    }

    @Test func 저장에_실패하면_기존_로그는_유지된다() {
        //    Given: 목록에 있는 운동으로 정상 로그가 하나 저장된 상태에서 잘못된 입력(예: painLevel 11) 준비
        //    When:  저장을 호출하면
        //    Then:  logs 개수는 여전히 1이고, errorMessage만 채워짐
    }
}
