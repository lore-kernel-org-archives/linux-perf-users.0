Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890647;
	b=CO87XmgJz0KKbMslxpeVdt73ytHtjXwJCmip7PZYeW72yBM16OjgxpEojmv+cidnjIH1
	 8nZwg3JCQycntJg839Q+gd4ZRLZLzQpG5WUr7tSe1BqgdQ+rHLOyoNtsyXaT/up9Ta2Yc
	 LBLhexbJEhrV3/HIxmIl3fqJu3ZSjoiI7zBbSnmV5CIxqADr+d/4XlaQbqvDhJcYr8kG2
	 Ch972dmjk/qjyxBxEi/Hk9AhR3A8LZij54QL7mmK1kOaki0PtulxAMGXWAfJoy6ET6FF+
	 TptC3ZEo2KUJC4T90o76bQWdw8uZ1bWykdAC0FfWhlQ4epPLfacFV2WiicgZQ78EP8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890647;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Q2Uunzii0RKOqJ2g0Mw0IbPC3rSaQkXquUtgigD3Jeo=;
	b=vb98BeW7m8j7A+b4+AneKCzurGUH7PNNV/0l5ZB7PGT9UfJhcsj1U3WaXhS/NjINlit0
	 zVNZ84yYNr4SbVq6JH/K5by75VVuPRPAAng2p7eUH8XkxLEPBQM+LFmMuOkgm6jU6zWJ9
	 eH4AVAfTOV5EfOKecnOKaiY1XX2Uyc9TxFOkrM6PGuZ0whBdruG6SsXHeGIHZtKJmdX8C
	 WxNQg5hf4lslGc5clCmg5JME7/E69Ua62D22c3mX+E01ETrrCoJauf17PCWOx8Jz8hRN/
	 eWSVOicZLqaB/7R4BoHeQn488nfHoIKqY2xOh9JbeXz5UX+bdwgmDtA/qrOYX3ZsZDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y2v34jU2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6DE2606A31D
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 08:17:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y2v34jU2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 322181F0092B;
	Thu, 10 Dec 2026 08:17:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796890647;
	bh=Q2Uunzii0RKOqJ2g0Mw0IbPC3rSaQkXquUtgigD3Jeo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y2v34jU2DTMBLcz8wVn+TZXeKZ7BWXvDAkJaMz7wYhTZDkR0QZVdPze8wGCtgiC6D
	 k4QUSLNN68qLBH7c+VU6GwHD+lhOZXAItX7C1ideX/de8gicBnwBJ7vP6TMmCSPuOa
	 56i1JLJ8iTlnjOw4wqdSihQOPSW+IFEO1YgNYIQSgdi2d4l1x6jbRyYI7GM6JWfAN7
	 /q7RQbUfBumP4TkmbGWBscBO/AV5APbOOcEr/+K6ajK8yq23lxwd2bZIFNxod9WQdw
	 QEg20pHIFclapSs+d6MXduYxsSvgrxCTUL3Q6oouN/729oJ/XSQ3gLz0RPELqXFunv
	 PUx4tXwhJHS8w==
Message-ID: <sashiko-outbox-260508@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 21/26] perf dso: Order dso__lock() before
 dso__data_open_lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namhyung Kim" <namhyung@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261210074926.84472-22-namhyung@kernel.org>
References: <20261210074926.84472-1-namhyung@kernel.org>
 <20261210074926.84472-22-namhyung@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 08:17:26 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] perf dso: open_dso_path() opens in host mountns if second
  setns fails
- [Medium] perf dso: double mountns enter/exit in try_to_open_dso() and
  open_dso_path()
- [Low] perf dso: dso__data_get_fd() ignores negative return from
  try_to_open_dso()
- [Low] perf dso: open_dso_path() enters mountns even when path->name is
  NULL
- [Low] perf dso: EMFILE retry race in __dso__find_binary_type() caches
  NOT_FOUND
--

commit ed8716bd6bfbca70975766f86ce68f097ace17ee
Author: Namhyung Kim <namhyung@kernel.org>

perf dso: Order dso__lock() before dso__data_open_lock

This commit reverses the lock ordering between dso__lock() and
dso__data_open_lock by resolving the filename and taking an nsinfo
reference under dso__lock() before re-acquiring dso__data_open_lock to
open the file.  It also narrows dso__data_open_lock in
__dso__find_binary_type() to cover only close_first_dso() on EMFILE
retries.

> diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
> index 5aa9c99cf8260..0cc20f9dbba29 100644
> --- a/tools/perf/util/dso.c
> +++ b/tools/perf/util/dso.c

[ ... ]

> @@ -742,59 +743,82 @@ void dso__put_filename(struct dso *dso __maybe_unus=
ed, char *filename, bool deco
>  	free(filename);
>  }
> =20
> -static int __open_dso(struct dso *dso, struct machine *machine,
> -		      enum dso_binary_type type)
> -	__must_hold(&dso__data_open_lock)
> -{
> -	int fd =3D -EINVAL;
> +struct dso_open_path {
>  	char *name;
> -	bool decomp =3D false;
> +	struct nsinfo *nsi;
> +	bool decomp;
> +	int err;
> +};
> =20
> -	mutex_lock(dso__lock(dso));
> +static void dso__prepare_open_locked(struct dso *dso, struct machine *ma=
chine,
> +				     enum dso_binary_type type,
> +				     struct dso_open_path *path)
> +	__must_hold(dso__lock(dso))
> +{
> +	struct nscookie nsc;
> +	bool nsenter =3D dso_binary_type__needs_ns(type);
> =20
> +	path->nsi =3D nsenter ? nsinfo__get(dso__nsinfo(dso)) : NULL;
> +	path->decomp =3D false;
> +	path->err =3D 0;
> +
> +	if (path->nsi)
> +		nsinfo__mountns_enter(path->nsi, &nsc);
>  	errno =3D 0;
> -	name =3D dso__get_filename(dso, machine ? machine->root_dir : "", &deco=
mp,
> -				 type);
> -	if (name) {
> -		fd =3D do_open(name);
> -	} else {
> -		if (errno =3D=3D 0)
> -			errno =3D ENOENT;
> -		fd =3D -errno;
> -	}
> +	path->name =3D dso__get_filename(dso, machine ? machine->root_dir : "",
> +				       &path->decomp, type);
> +	if (!path->name)
> +		path->err =3D errno ? -errno : -ENOENT;
> +	if (path->nsi)
> +		nsinfo__mountns_exit(&nsc);
> +}

[ ... ]

> -static int open_dso(struct dso *dso, struct machine *machine,
> -		    struct dso_data_entry *entry)
> +static int open_dso_path(struct dso *dso, struct dso_data_entry *entry,
> +			 struct dso_open_path *path)
>  	__must_hold(&dso__data_open_lock)
>  {
> -	int fd;
>  	struct nscookie nsc;
> -	bool nsenter =3D dso_binary_type__needs_ns(entry->type);
> +	bool nsenter =3D path->nsi !=3D NULL;

[Severity: Low]
Should nsenter also check path->name !=3D NULL here?

When dso__prepare_open_locked() fails to resolve the path, path->name is
NULL and path->decomp is false, so open_dso_path() performs no filesystem
operations inside the mount namespace.  Still calling
nsinfo__mountns_enter() adds unnecessary /proc opens and setns() calls,
and if fd exhaustion hits nsinfo__check_proc() during that call,
nsinfo__set_exited() permanently disables mount namespace switching for
all DSOs sharing that nsinfo.

> +	int fd;
> =20
> -	if (nsenter) {
> -		mutex_lock(dso__lock(dso));
> -		nsinfo__mountns_enter(dso__nsinfo(dso), &nsc);
> -		mutex_unlock(dso__lock(dso));
> -	}
> -	fd =3D __open_dso(dso, machine, entry->type);
> +	if (nsenter)
> +		nsinfo__mountns_enter(path->nsi, &nsc);
> +	if (path->name)
> +		fd =3D do_open(path->name);
> +	else
> +		fd =3D path->err;

[Severity: Medium]
Can do_open() open a host binary if this second nsinfo__mountns_enter()
fails?

Previously, open_dso() stayed in the target mount namespace across both
dso__get_filename() and do_open().  Because nsinfo__mountns_enter()
returns void and silently leaves the caller in the host mount namespace
when the target exits or /proc opens hit EMFILE (before do_open() can
call close_first_dso()), do_open(path->name) will run in the host mount
namespace.

For standard paths that also exist on the host, this silently opens and
caches the host binary under the container DSO.  For container-only paths
hitting transient EMFILE, do_open() fails with -ENOENT instead of -EMFILE,
causing set_open_status() to permanently mark entry->status as
DSO_DATA_STATUS_ERROR.

> +	dso__put_filename(dso, path->name, path->decomp);
>  	if (nsenter)
>  		nsinfo__mountns_exit(&nsc);

[Severity: Medium]
Is it possible to avoid doubling the mount namespace enter/exit
round-trips for containerized DSOs?

Previously, open_dso() entered and exited the target mount namespace once
for both dso__get_filename() and do_open().  Now dso__prepare_open_locked()
does a full enter/exit cycle and open_dso_path() repeats it while holding
global dso__data_open_lock.

Each cycle opens and parses /proc/<pid>/task/<tid>/status and both ns/mnt
files under global host_proc_lock along with getcwd(), fstat(), chdir(),
and two setns() syscalls, which adds overhead and lock contention on
every initial open and LRU reopen of a containerized DSO.

[ ... ]

> @@ -1048,17 +1071,22 @@ static int __dso__find_binary_type(struct dso *ds=
o)
>  	mutex_unlock(dso__lock(dso));
> =20
>  	if (ret =3D=3D -1 && retry++ < FIND_MAX_RETRY) {
> +		mutex_lock(&dso__data_open_lock);
>  		if (dso__data_open_cnt) {
>  			close_first_dso(NULL);
> +			mutex_unlock(&dso__data_open_lock);
>  			goto again;
>  		}
> +		mutex_unlock(&dso__data_open_lock);
>  	}
> =20
>  	if (ret =3D=3D -1) {
>  		mutex_lock(dso__lock(dso));
> -		dso__set_binary_type(dso, DSO_BINARY_TYPE__NOT_FOUND);
> -		ret =3D DSO_BINARY_TYPE__NOT_FOUND;
> -		dso__set_bintype_searched(dso);
> +		if (!dso__bintype_searched(dso)) {
> +			dso__set_binary_type(dso, DSO_BINARY_TYPE__NOT_FOUND);
> +			dso__set_bintype_searched(dso);
> +		}
> +		ret =3D dso__binary_type(dso);
>  		mutex_unlock(dso__lock(dso));
>  	}

[Severity: Low]
Can releasing dso__data_open_lock before the retry permanently poison
dso__binary_type() as DSO_BINARY_TYPE__NOT_FOUND on transient EMFILE?

When perf top runs near RLIMIT_NOFILE, the display thread searching for a
binary type can lose the freed fd slot to the sample-processing thread on
each retry:

display thread                        process thread
__dso__find_binary_type()
  dso__find_binary_type_locked() -> -1 (EMFILE)
  mutex_lock(&dso__data_open_lock)
  close_first_dso(NULL)
  mutex_unlock(&dso__data_open_lock)
                                      open_dso_path() -> do_open()
                                        claims the freed fd slot
  goto again
  dso__find_binary_type_locked() -> -1 (EMFILE)
  ... (3 retries) ...
  dso__set_binary_type(..., NOT_FOUND)  <-- permanently cached
  dso__set_bintype_searched(dso)

Because dso__bintype_searched() is then set, future lookups return
DSO_BINARY_TYPE__NOT_FOUND for the rest of the session even after fds are
freed.  Skipping dso__set_bintype_searched() on EMFILE (or holding
dso__lock(dso) before dso__data_open_lock across the retry) would avoid
caching the transient failure.

[ ... ]

> +static int try_to_open_dso(struct dso *dso, struct machine *machine,
> +			   struct dso_data_entry *entry)
> +	__must_hold(&dso__data_open_lock)
> +{
> +	struct dso_open_path path;
> +	enum dso_data_status status;
> +	int fd;
> +
> +	if (entry->fd >=3D 0)
> +		return 0;
> +
> +	/*
> +	 * Keep lock ordering as dso__lock() -> dso__data_open_lock.
> +	 * Drop dso__data_open_lock while resolving the filename under
> +	 * dso__lock(), then re-check status and fd after re-acquiring it.
> +	 */
> +	mutex_unlock(&dso__data_open_lock);
> +	mutex_lock(dso__lock(dso));
> +	dso__prepare_open_locked(dso, machine, entry->type, &path);
> +	mutex_unlock(dso__lock(dso));
> +	mutex_lock(&dso__data_open_lock);
> +
> +	down_read(&dso__data(dso)->lock);
> +	status =3D entry->status;
> +	up_read(&dso__data(dso)->lock);
> +	if (status =3D=3D DSO_DATA_STATUS_ERROR) {
> +		cleanup_open_path(dso, &path);
> +		return -1;
> +	}
> +	if (entry->fd >=3D 0) {
> +		cleanup_open_path(dso, &path);
> +		return 0;
> +	}

[Severity: Low]
Does dso__data_get_fd() now bypass this DSO_DATA_STATUS_ERROR check?

Unlike file_read() and file_size(), dso__data_get_fd() discards the
return value of try_to_open_dso():

tools/perf/util/dso.c:dso__data_get_fd() {
	...
	try_to_open_dso(dso, machine, entry);

	*fd =3D entry->fd;
	if (*fd >=3D 0)
		return true;
	...
}

While try_to_open_dso() drops dso__data_open_lock, a concurrent
file_size() can open entry->fd and then mark it errored without closing
it:

CPU0                                  CPU1
dso__data_get_fd()
  try_to_open_dso()
    mutex_unlock(&dso__data_open_lock)
                                      file_size()
                                        try_to_open_dso() -> opens fd
                                        fstat(entry->fd, &st) < 0
                                        entry->status =3D DSO_DATA_STATUS_E=
RROR
    mutex_lock(&dso__data_open_lock)
    status =3D=3D DSO_DATA_STATUS_ERROR
    return -1
  *fd =3D entry->fd
  if (*fd >=3D 0)
    return true;  <-- returns errored entry with lock held

Checking the return value of try_to_open_dso() in dso__data_get_fd()
would keep it consistent with file_read() and file_size().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210074926.8447=
2-1-namhyung@kernel.org?part=3D21
