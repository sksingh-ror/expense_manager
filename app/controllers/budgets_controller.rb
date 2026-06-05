class BudgetsController < ApplicationController
  def create
    @budget = Current.user.budgets.new(budget_params)
    if @budget.save
      redirect_to root_path(year: @budget.year, month: @budget.month), notice: "Budget saved successfully."
    else
      redirect_to root_path(year: @budget.year, month: @budget.month), alert: "Failed to save budget."
    end
  end

  def update
    @budget = Current.user.budgets.find(params[:id])
    if @budget.update(budget_params)
      redirect_to root_path(year: @budget.year, month: @budget.month), notice: "Budget updated successfully."
    else
      redirect_to root_path(year: @budget.year, month: @budget.month), alert: "Failed to update budget."
    end
  end

  private

  def budget_params
    params.require(:budget).permit(:year, :month, :amount)
  end
end
