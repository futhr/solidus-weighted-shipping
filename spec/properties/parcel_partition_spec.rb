# frozen_string_literal: true

RSpec.describe SolidusWeightedShipping::RateTable do
  it "charges each parcel separately and conserves weight at every band edge" do
    calculator = described_class.new(bands: [[1, 2], [3, 4], [5, 7]])
    (0..1000).each do |tenths|
      weight = Rational(tenths, 10)
      result = calculator.rate_for(weight)
      price = 0
      tenths.step(1, -50) do |remaining|
        price += case remaining
                 when 1..10 then 2
                 when 11..30 then 4
                 else 7
                 end
      end
      expect(result.amount).to eq(price), "incorrect price at #{weight}"
      accounted = 5 * result.full_parcel_count + result.remainder_weight_in_store_units
      expect(accounted).to eq(weight)
    end
  end
end
