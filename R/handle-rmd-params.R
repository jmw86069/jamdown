
#' Handle Rmarkdown params with default values
#'
#' Handle Rmarkdown params with content checks and default values
#'
#' The value for a parameter name is returned after applying
#' the following simple rules:
#'
#' 1. If the value is 'null' the value returned is `NULL`.
#' 2. If the value is '"default"' (in quotes) the value returned
#' is the value of argument `default`.
#' 3. If the parameter name does not exist, the value returned
#' is the value of argument `default`.
#'
#' The parameter `name` can be a vector with multiple values,
#' which will return the nested list component applied in order,
#' for example: `x[[name1]][[name2]][[name3]]`.
#'
#' Note that when using nested lists in the YAML format, it is
#' sometimes necessary to insert a layer `"value:"` before defining
#' the nested list.
#'
#' In the example below, the parameter 'models' is a `list` with
#' default values, which requires inserting 'value' before defining
#' the default values. This change solves an error when rendering,
#' which indicates that 'models is empty'.
#'
#' Format defined in the Rmd YAML header:
#' ```
#' params:
#'   adjp_cutoff: 0.05
#'   fold_cutoff: "default"
#'   mgm_cutoff: null
#'   models:
#'     value:
#'       BasicModel:
#'         design_colnames: ["Treatment", "Time"]
#' ```
#'
#' Observed format:
#' ```
#' params:
#'   adjp_cutoff: 0.05
#'   fold_cutoff: "default"
#'   mgm_cutoff: null
#'   models:
#'     BasicModel:
#'       design_colnames: ["Treatment", "Time"]
#' ```
#'
#' Therefore in the Examples below, data is defined using the
#' 'Observed format'.
#'
#' @return `atomic` vector or `list` based upon `x` and `name` provided.
#'
#' @family jamdown rmd_helpers
#'
#' @param x `list` object, typically 'params' in Rmarkdown context.
#' @param name `character` string with the name of the parameter
#'    which should match `names(params)`.
#'
#'    * Alternatively, for nested `list` values, provide a `character`
#'    vector with one or more values. Each value is applied in order
#'    to successive levels of the list.
#'    For example,
#'    if providing `c(name1, name2, name3)`, it will extract
#'    `x[[name1]][[name2]][[name3]]`. In this context, the value returned
#'    uses the name `name3`, from `x[[name1]][[name2]]`, and so the
#'    default is applied only to `name3`.
#'    That means if `name3` is not present in `x[[name1]][[name2]]` it
#'    will be handled by returning the value of `default` if defined.
#' @param default `character` or `numeric` default value to assign, with
#'    the following behavior:
#'    * if `name` is missing, the value in `default` is returned,
#'    * if `name` exists and has value `"default"`,
#'    the value in `default` is returned.
#'    * if the `name` exists but is set to `null` the value returned
#'    is `NULL`.
#' @param ... additional arguments are ignored.
#'
#' @examples
#' yaml_eg <- '
#' params:
#'   title: "Default Title"
#'   adjp_cutoff: 0.05
#'   fold_cutoff: "default"
#'   mgm_cutoff: null
#'   models:
#'     BasicModel:
#'       design_colnames: ["Treatment", "Time"]
#'       max_depth: 2
#'       normgroup: null
#'       mgm_cutoff: 4
#'       group: ""
#' '
#' params <- yaml::read_yaml(textConnection(yaml_eg))$params;
#'
#' handle_rmd_params(params, "adjp_cutoff", 0.1)
#' #> 0.05
#'
#' handle_rmd_params(params, "fold_cutoff", 1.5)
#' #> 1.5
#'
#' handle_rmd_params(params, "mgm_cutoff", 5)
#' #> NULL
#'
#' handle_rmd_params(params, c("models", "BasicModel", "mgm_cutoff"), 5)
#' #> NULL
#'
#' @export
handle_rmd_params <- function
(x,
 name,
 default=NULL,
 ...)
{
   # if name has length > 1 then extract n-1
   if (length(name) > 1) {
      name1 <- head(name, -1);
      name <- tail(name, 1);
      x <- Reduce(function(a, b) a[[b]], name1, init=x)
   }

   # handle intentional null
   if ((name %in% names(x) &&
         length(x[[name]]) == 0) ||
         (length(x[[name]]) > 0 &&
               all(tolower(x[[name]]) %in% "null"))) {
      return(NULL)
   }
   if (length(x[[name]]) == 0 ||
         all(x[[name]] %in% c("default"))) {
      return(default)
   }
   return(x[[name]])
}
