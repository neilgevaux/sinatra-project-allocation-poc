require 'spec_helper'

RSpec.describe 'The home page' do
  it 'successfully loads and displays the correct title' do
    get '/'

    expect(last_response).to be_ok
    
    expect(last_response.body).to include('CS Project Allocations')
  end
end
