Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797053997;
	b=Qhiw9xVzJ1Ix/ScN/PB/jCyghAVLAQTnQKKYGeQkvoSAvqwgYtSr9U7Q/KZR7rVawCy6
	 xiwhTAvj2bQonDdTgWIn8iJGMFizsNU+gWyTJDET6dsqZ7iSPVzd98dsgRHqPCNkL8RJb
	 F2PdNGKHX+GFnNmE3YbiT/uufCrKUMs4a4WMcwe7DawrrTcYKtc2exnA9bWGzQMGCTRO7
	 1RT7HyjvsrpMMKKYgNMH19KLoEFW6WTE5v0MeMhc8WfxrGf3/unKcfX7gmf7/dXO0Lv02
	 dw12ZEnbeBpbfQyZ6KIaEMXGHjAk/UzXq/2PbeJvJetQ7Nt6T7ArBbtuJ6B2SrwxLlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797053997;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2hUMiY4RZL6Bxdhiq/T0vXgd+yyV8AdEoTLgsMrbfKI=;
	b=Zg7RZt2nvjTh1YbhmOyR5KjrfGFaBW5VLSb8cxvIsVEdwOmA31Rb6cDiRcReDUaHD8s3
	 WHKb33FCQp/CyvhQT01VtRHYL6UH5ybLV/licpJcbgUWeCxmUi/5bfLkFu3231wuXov30
	 hkTaCLC3Uj6IksET9hR42SgEixcQO0HxJGT8l1IWQYAPHGjKqTxn5xQpc6L4psIeze7EY
	 WETuNcBWnKrVjl7rRYw7Kj3bs/yT6zreU+QOcR2bh4fHV53V7O4gC+44n0tVELbuha3aJ
	 EQ4XRIPOssOJllJTf3W0F0aPwbP9OhloxYOrsEXp77o+ORgun9nkgHdUZvq4PPVykGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AfjT8hob;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B362606A31A
	for <linux-perf-users@vger.kernel.org>; Sat, 12 Dec 2026 05:39:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AfjT8hob
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC18D1F01562;
	Sat, 12 Dec 2026 05:39:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797053997;
	bh=2hUMiY4RZL6Bxdhiq/T0vXgd+yyV8AdEoTLgsMrbfKI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AfjT8hobFgtmjAIBphLomzdg8lTuxgUO8c8bHPfsVg4Rggdf7lcrCLh7Lzds8lQMZ
	 u6rj7QgANu51gxrB4g1oozBRWohTUJDh0WkX+5JM2h/26zLgmjjLuVSxRCxf47bkso
	 d2oQuXqP7y9IovW6+tlmLBSTcba1yydc4C+SKOzwkeWTi97ah6NH8b+jORHlLMl/jB
	 XKfo3aw7al/t5RZH+hWKH3hDYeehPzx5z8J1+NbIZJNUdTQuewQCjx2xr9eIcrHSSA
	 8BtpuZ+ZMpvQe1MZidyBpJPEZMtMeM2nq+Q6T2iwzyUYAGWrn7RZbWoYIDsfVtKuRX
	 FHNLMzEFghmAg==
Message-ID: <sashiko-outbox-265098@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 22/26] perf dso: Add locked variants of
 dso__data_size() and dso__data_read_offset()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namhyung Kim" <namhyung@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261212051736.195902-23-namhyung@kernel.org>
References: <20261212051736.195902-1-namhyung@kernel.org>
 <20261212051736.195902-23-namhyung@kernel.org>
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
Date: Sat, 12 Dec 2026 05:39:56 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf dso: try_to_open_dso_locked() skips EMFILE retry on
  dso__get_filename()
--

commit ac953b7656f99df5d432f285948c433744e5d87d
Author: Namhyung Kim <namhyung@kernel.org>

perf dso: Add locked variants of dso__data_size() and dso__data_read_offset=
()

This commit adds try_to_open_dso_locked(), threads a try_open callback
through the internal DSO data size and cache I/O helpers, and exposes
dso__data_size_locked() and dso__data_read_offset_locked() for callers
that already hold dso__lock(dso).

> diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
> index 3a66dd20ddaeb..1bfe604b6d0d2 100644
> --- a/tools/perf/util/dso.c
> +++ b/tools/perf/util/dso.c
> @@ -1062,6 +1062,47 @@ static int register_open_fd(struct dso *dso, struc=
t dso_data_entry *entry, int f
>  	return set_open_status(dso, entry, fd);
>  }
> =20
> +typedef int (*try_open_fn)(struct dso *dso, struct machine *machine,
> +			   struct dso_data_entry *entry);
> +
> +static int try_to_open_dso_locked(struct dso *dso, struct machine *machi=
ne,
> +				  struct dso_data_entry *entry)
> +	__must_hold(dso__lock(dso))
> +	__must_hold(&dso__data_open_lock)
> +{
> +	struct nscookie nsc;
> +	bool nsenter =3D dso_binary_type__needs_ns(entry->type);
> +	bool decomp =3D false;
> +	char *name;
> +	int fd;
> +
> +	if (entry->fd >=3D 0)
> +		return 0;
> +
> +	if (nsenter)
> +		nsinfo__mountns_enter(dso__nsinfo(dso), &nsc);
> +	errno =3D 0;
> +	name =3D dso__get_filename(dso, machine ? machine->root_dir : "",
> +				 &decomp, entry->type);
> +	if (name) {
> +		do {
> +			fd =3D do_open_once(name);
> +			if (fd !=3D -EMFILE || !dso__data_open_cnt)
> +				break;
> +			close_first_dso(NULL);
> +		} while (1);
> +	} else {
> +		fd =3D errno ? -errno : -ENOENT;
> +	}
> +	dso__put_filename(dso, name, decomp);
> +	if (nsenter)
> +		nsinfo__mountns_exit(&nsc);
> +
> +	if (fd >=3D 0)
> +		return register_open_fd(dso, entry, fd);
> +	return set_open_status(dso, entry, fd);
> +}

[Severity: Medium]
Can try_to_open_dso_locked() fail with -EMFILE without evicting a cached
fd when dso__get_filename() hits RLIMIT_NOFILE?

For DSO_BINARY_TYPE__DEBUGLINK, dso__get_filename() calls
dso__read_binary_type_filename() -> filename__read_debuglink() -> open().
At RLIMIT_NOFILE with dso__data_open_cnt > 0, it returns NULL with errno
set to EMFILE, taking the else branch and skipping close_first_dso(NULL).

Unlike try_to_open_dso(), which retries open_dso_once_locked() after
close_first_dso(NULL), locked callers get a spurious -EMFILE even when
cached fds could be evicted.  Moving dso__get_filename() into the retry
loop inside the mount namespace cycle would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212051736.1959=
02-1-namhyung@kernel.org?part=3D22
