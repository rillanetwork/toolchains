def file(name, location):
    return "{name} uid=0 gid=0 time=1672560000 mode=0755 type=file content=$(location {location})".format(
        name = name,
        location = location,
    )

def link(name, target):
    return "{name} uid=0 gid=0 time=1672560000 mode=0755 type=link link={target}".format(
        name = name,
        target = target,
    )

def null(name):
    return "{name} uid=0 gid=0 time=1672560000 mode=0755 type=file".format(
        name = name,
    )

def mtree(name, contents, outs, srcs = []):
    cmd = """\
cat <<EOF > $(@)
{lines}
EOF
""".format(lines = "\n".join(contents))

    native.genrule(
        name = name,
        srcs = srcs,
        cmd = cmd,
        outs = outs,
    )
