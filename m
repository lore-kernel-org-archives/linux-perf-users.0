Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598383;
	b=WWkFjg2bYkCwvt3jPH/+Hts5QW3S9p7Lf2tULvGgeADTP3iu7Zu+oxbp2RdUHFrl/9/a
	 y4O52Q7vdowbqL1U6G2C4wF9ZhgZUBU2ku2agOcxThs73TzRNYBBwScWHp/wurEELK7aZ
	 D9Ga7f651tjYx0WV2Xp3nF3NGyKWheBm4qi0nfj8byDq7eG35/yMVfO3Rx6cl8O231vmB
	 9tpysyNCzOjqzQv/vP+sqdTx6Uj7P+w/5GKAMoqXnGPs1dYHnV7sclWLU21CHdNdv4T7p
	 J+y9Wr/FpwxwamJOqk1ASc92LiRmTyVJJ43XelFnoxS9w5hDwza2IqDNEW8ryJPDAoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598383;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=VsjDAllHOS4E/cluvo9H3XukBxWFRrgUlw9qhSQ9SwI=;
	b=ecRbISAIB7L9X1mMhi7hS5FXTHnDRZ2VqBrTvxHYVdo4xiFgOmD+PezmiLXb3fS9BFYX
	 bWGP8XdPPYEo+GZM1n8WBbNBwHYIs65FWL92b82Fkc5A273qrg8L28aBaP9d1B6ghzFTd
	 v9tgM9qhpi1/SdXT2eO9R7z/mNHwWu6EKH5MA47ZpSB77/XUB1kv+/J/8S9MY3Px9kIgc
	 1YoEokPbl8Sdt0pB1GEAbxFI7Hh/SMxnDxph4HvwPDsKTGdyAisD6lGxSVzyr4/J0zb44
	 RzDLfaKny2T4EtVm+9E7g89h/0/va8QNBI+9kz9rUXiH6TdEpmSx5e/VsCMNNChT4GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ixphLe1l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77BB4606A31F
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 23:06:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ixphLe1l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F2431F0092B;
	Sun,  6 Dec 2026 23:06:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796598383;
	bh=VsjDAllHOS4E/cluvo9H3XukBxWFRrgUlw9qhSQ9SwI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ixphLe1lI0qL2BRMnj606e4yHpSm7Al8+m+NxEZxdMEG9J7VJM/CFlziGHtkywSG6
	 lgFh72VMo/srTzI3fiUUcl0X0/7Yi4FSDsacVjn2eR0IuzVa5IY/qk9t0NMM0+3ufn
	 soHV2niH+mwxPraZW1RVaXPE9IkrAa4ob6G4vXSP0N4rYxGmYAa34zaOnHVwO6Pp6P
	 P5o0Y4mGbbbkGkaR2QVKzoc0+R72HRPWa6D+Tggsi+RhumgVJ74vhYfCasrLopwOQe
	 5+ipKKCLJBr0t0Zl3Wc26zjVLzl9AZxVMkOLk1QBdAad4QmS4TpR1rJO8g8fz4bivH
	 /mUIqqip0sMlg==
Message-ID: <sashiko-outbox-253000@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 21/21] perf test: Add lazy symbol DSO data cache test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namhyung Kim" <namhyung@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261206224731.3306351-22-namhyung@kernel.org>
References: <20261206224731.3306351-1-namhyung@kernel.org>
 <20261206224731.3306351-22-namhyung@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 23:06:22 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf test: test__symbol_lazy_cache() unlink fails to verify
  page cache
--

commit c79511e21d3642e2e78bf7ae2016b36324b1d6c0
Author: Namhyung Kim <namhyung@kernel.org>

perf test: Add lazy symbol DSO data cache test

This commit adds test__symbol_lazy_cache() to the lazy symbol loading
test suite to check DSO data fd caching, reopening after
dso__data_close(), and cached page reads.

> diff --git a/tools/perf/tests/symbol-lazy.c b/tools/perf/tests/symbol-laz=
y.c
> index 08fb2fe1d8c75..60ea3987251c8 100644
> --- a/tools/perf/tests/symbol-lazy.c
> +++ b/tools/perf/tests/symbol-lazy.c
> @@ -632,6 +632,79 @@ static int test__symbol_lazy_parity(struct test_suit=
e *test __maybe_unused,
>  	return ret;
>  }
> =20
> +/*
> + * Verify lazy symbol name loading uses the DSO data cache (keeping the =
fd open
> + * for symtab_type and serving cached pages after closing/unlinking).
> + */
> +static int test__symbol_lazy_cache(struct test_suite *test __maybe_unuse=
d,
> +				   int subtest __maybe_unused)

[ ... ]

> +	if (!dso__data_is_open(f.dso, dso__symtab_type(f.dso))) {
> +		pr_debug("symtab fd should be open again after lookup\n");
> +		goto out_exit;
> +	}
> +
> +	/* Name 2 is in the same cached page and resolves even after unlink. */
> +	unlink(f.path);
> +	sym =3D dso__find_symbol_nocache(f.dso, LAZY_SYM_START + 2 * LAZY_SYM_S=
IZE);
> +	if (!lazy_symbol_ok(sym, &f, 2)) {
> +		pr_debug("lookup of cached name 2 failed\n");
> +		goto out_exit;
> +	}

[Severity: Medium]
Does unlinking f.path here actually verify that name 2 is served from the
DSO data page cache?

entry->fd is still open when unlink(f.path) runs, so the underlying inode
remains readable via pread(entry->fd, ...).  Even if page caching were
completely bypassed, the lookup of name 2 would still pass; unlinking only
proves f.path is not reopened by pathname.

Truncating f.path in place (for example truncate(f.path, 0)) while the fd
is open would make an uncached pread() hit end of file while a cache hit
still resolves name 2.

Separately, the header comment says the test verifies serving cached pages
after closing and unlinking, which matches neither the test order (name 1
reopens the fd before unlink()) nor close_entry_fd() zeroing
entry->file_size so file_size() reopens the file before cached_io() runs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206224731.3306=
351-1-namhyung@kernel.org?part=3D21
