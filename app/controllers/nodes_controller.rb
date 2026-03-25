class NodesController < ApplicationController

    before_action :set_node, only: [:update, :destroy, :move]

    def index
        nodes = policy_scope(Node)
        roots = nodes.where(parent_id: nil)
        render json: build_tree(roots)
    end

    def create
        node = Node.new(node_params)
        node.user = current_user
        authorize node
        node.save!
        render json: node
    end

    def update
        authorize @node
        @node.update!(node_params)
        render json: @node
    end

    def destroy
        authorize @node
        @node.destroy
        head :no_content
    end

    def move
        authorize @node, :move?
        new_parent = Node.find(params[:new_parent_id])
        if descendants?(@node, new_parent)
            return render json: { error: 'Cannot move a node to its descendant.' }, status: :unprocessable_entity
        end
        @node.update!(parent: new_parent)
        render json: @node
    end

    private

    def set_node
        @node = Node.find(params[:id])
    end

    def node_params
        params.require(:node).permit(:name, :node_type, :parent_id)
    end

    def build_tree(nodes)
        nodes.map do |node|
            {
                id: node.id,
                name: node.name,
                node_type: node.node_type,
                children: build_tree(node.children)
            }
        end
    end

    def descendants?(node, target)
        return false if target.nil?
        return true if target.id == node.id

        descendants?(node, target.parent)
    end
end
