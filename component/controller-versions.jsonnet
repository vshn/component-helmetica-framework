local kap = import 'lib/kapitan.libjsonnet';

{
  'controller-versions': std.get(
    kap.inventory().parameters.helmetica_framework,
    'controller_versions',
    {}
  ),
}
