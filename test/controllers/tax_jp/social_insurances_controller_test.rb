require 'test_helper'

module TaxJp
  class SocialInsurancesControllerTest < ActionDispatch::IntegrationTest
    include Engine.routes.url_helpers

    # ダミーアプリには sassc がなくレイアウトのSCSSをコンパイルできないため、本文のみ検証する
    setup { TaxJp::SocialInsurancesController.layout false }
    teardown { TaxJp::SocialInsurancesController.layout 'tax_jp/application' }

    def test_子ども子育て支援金を表示する
      get social_insurances_url, params: {commit: '表示', finder: {from: '2026-04-01', prefecture_code: '13'}}

      assert_response :success
      assert_select 'thead th', text: '子ども・子育て支援金'
      # 第1級（標準報酬月額 58,000円 × 0.23%）
      assert_select 'tbody tr:first-child td:nth-child(10)', text: '133.4'
      assert_select 'tbody tr:first-child td:nth-child(11)', text: '66.7'
    end

    def test_適用前の子ども子育て支援金は空欄
      get social_insurances_url, params: {commit: '表示', finder: {from: '2026-03-31', prefecture_code: '13'}}

      assert_response :success
      assert_select 'tbody tr:first-child td:nth-child(10)', text: ''
      assert_select 'tbody tr:first-child td:nth-child(11)', text: ''
    end
  end
end
