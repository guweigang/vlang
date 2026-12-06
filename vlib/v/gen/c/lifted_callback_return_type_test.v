module c

import v.flat
import v.types

fn test_lifted_callback_uses_its_declared_return_type_when_short_names_overlap() {
	mut ast := flat.FlatAst.new()
	name := '__anon_fn_498'
	mut checker := types.TypeChecker.new(&ast)
	checker.cur_module = 'main'
	checker.fn_ret_types[name] = checker.parse_resolution_type(flat.source_type_id('!int'))
	mut generator := FlatGen.new()
	generator.a = &ast
	generator.tc = &checker
	callback := flat.Node{kind: .fn_decl, value: name, typ: flat.source_type_void}
	assert generator.fn_node_return_type(callback, 'main') is types.Void
}
