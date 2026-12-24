Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798144612;
	b=fWaLkzlWnFN9iK6xaPrPTEHUFQieX8nj4loQVHJhszTzzJ+n1V5r5KGv/3KgfqUZUNNk
	 EIAVM7iGXrMYVvG7rR0mHKuj4kJWAKAPXlx1jR5bjcxGbzlr/O1Uuhlmy009mxumnuHhi
	 +NozAEP2U3kxs/Rya3VK4oIJbSLSurnYVGkqHM33Cx8Mb6iVAgheHpTOo1mYiklBnWL8x
	 GEXIbHCdsOIO949XzFAwNsz8ntHNdeqMpBHuEAb9GeH+gT0OoxZlXuE2QOKHDv+Wo8ZyC
	 nFmmFuE5yJuUES3weY6B2irOF2QhlC0+L7ocBPTyye66ev3uaFsKfktTalhCCDxD7ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798144612;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3I2wYKLt+N5kMViYmkKdT2hSzgu4UE8Qmfsc1VeMa4I=;
	b=yVWQ3mkz5FyYdtjOw2/fDUXRRM+sEt7MxXYAnF5ZonCRWwFuurBtEXQ2htiEFEGKjW7x
	 6Wsoscbc/ANviWH6LnPoblcZc9FyYw3DndcJrozeeAnKqz0bq+0rGkKEXnk8toJLgToeD
	 H9SkzBY7IhPoM6HfqfMxof0nVXnrNxofEuzOfQMG/SFFV+bnkSXcIHAF25EvRWL0eLp3V
	 bxDtH+D9flJ3FitfEPDsif36Fl6dxyIID9Kgt9fzc37AQvudgzFwAbAaC08479LaDUitW
	 tTMnpS/2XPfQx/I5sCe8kBizmYQXlK56RuOe7lV1JQX42oCMhup6lgMr1ZMJXrEoBlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IWAruEvg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32292606A321
	for <linux-perf-users@vger.kernel.org>; Thu, 24 Dec 2026 20:36:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IWAruEvg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D20351F000DA;
	Thu, 24 Dec 2026 20:36:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798144611;
	bh=3I2wYKLt+N5kMViYmkKdT2hSzgu4UE8Qmfsc1VeMa4I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IWAruEvgWlmNzKmjpKoR0eeUgmWy1Q5YSxx0P0CB1+/EREbLoGa/S4sPdW4OSRID+
	 y++nTetsrE5J4pUwidDpP6M/rUm1W1Fd+MpOG3MneqzI3BdOSrig8oj9qajGlFq6CJ
	 ww6LbvhIf4KgwL1cnSssyaUtDFAlHAcHkPycfZ3i/GR5sORpyAr6BDk/5eL+MRZKkT
	 fLklAymlCfuGM07NjX2NlWjN2RtI/42Bm2JKdnhJfbEBWhGilYfbbXfkAQFEGsrdYO
	 PIg/9xXN0llUYjmoOZnX0diVznlD7ahFAmP2LdKoLOnidfVPQlaGru5kZB6fyxyQKS
	 GFZ0FYZE3lK5g==
Message-ID: <sashiko-outbox-287675@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] perf: Fix use-after-free of ctx->task
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tristan Madani" <tristmd@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261224201846.3749435-1-tristmd@gmail.com>
References: <20261224201846.3749435-1-tristmd@gmail.com>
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
Date: Thu, 24 Dec 2026 20:36:51 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("perf: Fix use-after-free of ctx->task in perf_instal..."): 2
  potential issues (1 Medium, 1 Low)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224201846.3749=
435-1-tristmd@gmail.com
