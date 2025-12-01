function fish_right_prompt
    # Get current K8s context
    set -l k8s_context (kubectl config current-context 2>/dev/null)
    if test $status -ne 0
        set k8s_context "no context"
    end

    # Get current K8s namespace
    set -l k8s_namespace (kubectl config view --minify --output 'jsonpath={..namespace}' 2>/dev/null)
    if test -z "$k8s_namespace"
        set k8s_namespace "default"
    end

    # Set colors
    set -l normal (set_color normal)
    set -l turquoise (set_color 5fdfff)
    set -l orange (set_color yellow)

    # Configure colors for k8s status
    set -l k8s_color $turquoise
    if test "$k8s_context" = "no context"
        set k8s_color $orange
    end

    # Show k8s status and timestamp
    echo -n -s $k8s_color "⎈ ("$k8s_context "|" $k8s_namespace ") " 
end
