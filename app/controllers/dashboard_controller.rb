class DashboardController < ApplicationController
  def index
    @year = (params[:year] || Date.current.year).to_i
    @month = (params[:month] || Date.current.month).to_i

    year_start = Date.new(@year, 1, 1)
    year_end = Date.new(@year, 12, 31)
    
    year_expenses = Current.user.expenses.where(date: year_start..year_end)
    
    @monthly_totals = year_expenses.group("EXTRACT(MONTH FROM date)").sum(:amount).transform_keys(&:to_i)

    budgets = Current.user.budgets.where(year: @year)
    @monthly_budgets = budgets.index_by(&:month)
    
    @current_budget = @monthly_budgets[@month] || Current.user.budgets.new(year: @year, month: @month)

    month_start = Date.new(@year, @month, 1)
    month_end = month_start.end_of_month
    @expenses = Current.user.expenses.where(date: month_start..month_end).order(date: :desc, created_at: :desc)
  end
end
