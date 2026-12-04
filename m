Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796404778;
	b=J4FUfzMhmUMAGsx9xKv1612McN5YA7e6u+jVz6eJ04Zyl0y4bj44oI5zgxkFdHrZcUUw
	 1MrbgcQxwO6q8CunNNdhSox367ArkKOw9+/Om0lKHZ8g9xXhANBCb2b1BqIMxhIGntMWa
	 DVPKu/ZyvqeCaWgIpwI2vNPE6R+QqvjLrKbXwibEW7vP0aQ7HByUz9Nve4kfYm1jgCsI0
	 sp/H/ztC2/pqWUGnGWecj1HlOo6ezeaDxzxDAKs2MAezrD7rSKUzH2qTz03o+RKhF0s4G
	 vyFZgmGH1hhnq7FN7fGhpHunW3AJWNkEYOeMgW6wKTO1c4uAqCjXrU7eWjs/eMEwmwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404778;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=1xt3UcuxVCfRCgpzvigzDBbmXQVRVuacpAnnwtgVBf4=;
	b=irCyPBOR/UoJ55Gm7KOFhvOabj8X4Ss4qlc+/RwCI/g0Q+ImnoKm9u6GRa7uUMqD7XSO
	 nRCUEs5ra4Tw5doHUgH3rg6L+r5h3iL70pbAtAC/y1v5B5QKDnuefVlUkcW5XbUcLMiZ9
	 rsUIJNcxZSRVuogLoDtc05cCd7FdUe7eOGBt9VFLXoykvI+hHxABNHqVsuA30hx1ojQ7N
	 F7jj3ZGqr2R73apwqIxH0P93wIKCU0/o9UKbIkkZo+31LIxqtFOXJEJuHJYjUVO6GIsjy
	 iQUakoZx6ixjnYdnHWKtr3HFgn5CyZcuuzE3ADQccCp0NoNJnVJ9W3fQexZpwtlJNqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=omSlc9ml;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03FDC606A32D
	for <linux-perf-users@vger.kernel.org>; Fri,  4 Dec 2026 17:19:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=omSlc9ml
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BC481F00A13;
	Fri,  4 Dec 2026 17:19:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796404777;
	bh=1xt3UcuxVCfRCgpzvigzDBbmXQVRVuacpAnnwtgVBf4=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=omSlc9ml4naokaov/jsuuJf0uAulGQoDIvzjxiyORrBRd2PZJwfNUi4Bcd3uPAr19
	 Gh5OsNOOpleTKqVzlernkob7Qmj6UCphCvZAWK8BiFIEirHeiWMFYfZfOkM4V2L/ga
	 3qwXYsweW7tclw4l+JhX0uktIv0YQmVhXnbVIA1ir6Ug+nu+eX+1bEYYvZP8xU0sOs
	 mZMWE4NEOmN4NqKdkunXeyCQvw+dX8xy/8Fs/FwcxRfjiAmX+rDKM3grusPAd320bR
	 5BpJls80YG/vL4sqNVbITGKhKJ5bk5wJIzrz6rR3o2FkUM2eRyzwqM55maKL6IuQTM
	 g3+JxMopa7j/A==
From: Namhyung Kim <namhyung@kernel.org>
To: acme@kernel.org, jolsa@kernel.org, adrian.hunter@intel.com, 
 james.clark@linaro.org, tmricht@linux.ibm.com, maddy@linux.ibm.com, 
 irogers@google.com, bradley.morgan@linux.dev, 
 Athira Rajeev <atrajeev@linux.ibm.com>
Cc: linux-perf-users@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 hbathini@linux.vnet.ibm.com, tejas05@linux.ibm.com, tshah@linux.ibm.com, 
 sashiko-bot@kernel.org
In-Reply-To: <20261202172048.99786-1-atrajeev@linux.ibm.com>
References: <20261202172048.99786-1-atrajeev@linux.ibm.com>
Subject: Re: [PATCH V3 1/2] perf disasm powerpc: Don't use a string literal
 as the instruction name
Message-Id: <179640477695.2874206.4277511575293037058.b4-ty@b4>
Date: Fri, 04 Dec 2026 09:19:36 -0800
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Wed, 02 Dec 2026 22:50:47 +0530, Athira Rajeev wrote:
> When the disassembler isn't used, disasm_line__parse_powerpc() sets the
> instruction name to the string literal "".  That name is owned by the
> disasm_line: disasm_line__free() does zfree(&dl->ins.name), and
> check_ppc_insn() replaces it with a strdup()ed name when the raw
> instruction is a memory or arithmetic one.
> 
> For instructions that check_ppc_insn() doesn't name, the literal is
> passed to free(), which makes glibc abort with "free(): invalid
> pointer".
> 
> [...]

Applied to perf-tools-next, thanks!

Best regards
Namhyung


