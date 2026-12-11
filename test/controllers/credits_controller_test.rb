require "test_helper"

class CreditsControllerTest < ActionDispatch::IntegrationTest
  fixtures :books, :people, :roles, :credits

  setup do
    @book   = books(:one)
    @role   = roles(:author)
    @credit = credits(:book_one_author_ada) # existe en fixtures, sirve para edit/update/destroy
  end

  test "should get index" do
    get book_credits_url(@book)
    assert_response :success
  end

  test "book exists" do
    assert Book.exists?(books(:one).id)
  end


  test "should get new" do
    get new_book_credit_url(@book)
    assert_response :success
  end

  test "should create credit for a different combination (non-duplicate)" do
    # Creamos en otro libro/persona para NO chocar con fixtures existentes
    other_book   = books(:two)
    other_person = people(:one) # asegúrate que NO exista ya en credits.yml con book :two

    assert_difference("Credit.count", 1) do
      post book_credits_url(other_book), params: {
        credit: { person_id: other_person.id, role_id: @role.id }
      }
    end
    assert_redirected_to book_url(other_book)
  end

  test "should show edit" do
    get edit_book_credit_url(@book, @credit)
    assert_response :success
  end

  test "should update credit (change person)" do
    other_person = people(:three)
    patch book_credit_url(@book, @credit), params: { credit: { person_id: other_person.id } }
    assert_redirected_to book_url(@book)
    @credit.reload
    assert_equal other_person, @credit.person
  end

  test "should destroy credit" do
    assert_difference("Credit.count", -1) do
      delete book_credit_url(@book, @credit)
    end
    assert_redirected_to book_url(@book)
  end

  test "should not create duplicate credit (unique constraint -> 422)" do
    # Intentamos duplicar exactamente @credit
    assert_no_difference("Credit.count") do
      post book_credits_url(@book), params: {
        credit: {
          person_id: @credit.person_id,
          role_id:   @credit.role_id
          # creditable ya viene de @book por la ruta anidada
        }
      }
    end
    # Para evitar el warning de Rack sobre :unprocessable_content, puedes usar 422
    assert_response 422
  end

  test "should validate presence (missing person_id -> 422)" do
    assert_no_difference("Credit.count") do
      post book_credits_url(@book), params: {
        credit: { person_id: nil, role_id: @role.id }
      }
    end
    assert_response 422
  end
end

