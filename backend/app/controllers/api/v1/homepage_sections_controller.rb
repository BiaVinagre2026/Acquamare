module Api
  module V1
    class HomepageSectionsController < ApplicationController
      def index
        sections = HomepageSection.active.storefront_order
        render json: { data: sections.map { |section| HomepageSectionSerializer.render(section) } }
      end

      def show
        section = HomepageSection.active.find_by!(key: params[:id])
        render json: { data: HomepageSectionSerializer.render(section) }
      end
    end
  end
end
