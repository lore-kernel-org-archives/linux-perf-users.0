Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797479424;
	b=N2KCg7gAw6i23Pkuq86MdXlcL8GOz9JvfR4IrE8T1no+fsAr+KCOZn1irlZo4XPaLEmw
	 zQJOiaA+F+OitszQ9sVPafzLYtJ6pEQSfQu2b7eqZUEHdOiCUl2Q7eGXCFPoGoNaMWe2A
	 k9uEGUrrnHLRWQ5Y48l331IgiJeKA6angmuQbdhYMJ7YHNlxfVEA23wDEGqVDWvdROKtG
	 NCp2/tQkAmLi7oD+JLaDI7dwK/5OWTJRkQ0cWvs8AAuHQBBWIBL0OgQveMy2oKVV4AvNt
	 TdSeSNpd8/7tJtMo6g9aIMFESoRqrf+Wsr1XuhRgYVMPotATbMQPvgzUcxbB8Dc03Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479424;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ktWFBxGJoHGOOAtVzWyxcoIoIOkbYczhPgA6HGrNjF4=;
	b=xogcvsXySbGFzhQOmICa1bg+GzS5kDKrlMQb0CJQ+b57oCbmvh0FWSaBNW9V3WAzRvzm
	 uatgPW4R0fKjOmhCBaM2opvvKDjDudXWQdihTSptrnyNgi/kWY0OKnLD0GEgQQXgM0m0j
	 iGpnWc/y6HQYuHe0550NQVEZcBpR2bu+VJRm3l78SQdjQwZ4dQtNcfX7NLIPPCVXI1n2E
	 8KVn2bkPH9jRIg3rm6Im9jNHJsP8gAZoGv0xwbgE3SwxAdHqbBRpPBKwxRstuhQdMq5Nb
	 T/dB5KQM1y0ZNDaTpv6YkujhlbZq12rW+lApUcPzRUHdnUlUVD+HS6FDSLz9vCqJw7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NZxn/nEQ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3938606A322
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 03:50:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NZxn/nEQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A3241F01564;
	Thu, 17 Dec 2026 03:50:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797479424;
	bh=ktWFBxGJoHGOOAtVzWyxcoIoIOkbYczhPgA6HGrNjF4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NZxn/nEQiEwdi6gGNBaR3nwAZpGjFDegeuvpe22wz4KQKMgXQFuXjNnY07arH97il
	 FNANkfrNiyg+W2l7v4xdoOGctVBALiBheisOG5TqWSGogLfSZljJsSMCN+bnZm1O5+
	 MLaaUC+lsr9RPszkt9V8ViW3vd2aPflW+P+2DMNLEMHIVFdhtcs43bTKaMN2WJVAyM
	 bQFVjMeGs767yslsMvujrGWOrOt35LWN2fHx2lrn/vWSzgzFGoc4jo+Ua+2CNBTOCU
	 ctx308Bf61l1zV82BSUqZ6V4TI9cyZyq+b6qim7P2H9j0k6ZX/EIARhUDInadnmGIn
	 aePVhQQzVBtEA==
Message-ID: <sashiko-outbox-274426@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/4] perf/core: Fix wakeup watermark underflow, race,
 and drift
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hans Lin" <tsehanlin@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261217033839.4044509-1-tsehanlin@google.com>
References: <20261217033839.4044509-1-tsehanlin@google.com>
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
Date: Thu, 17 Dec 2026 03:50:24 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 2-4: no issues found.
- Patch 1 ("perf/core: Clamp wakeup watermark as unsigned long"): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217033839.4044=
509-1-tsehanlin@google.com
