Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796755525;
	b=PIFRxEpB5taaZIOSu1jeTKSalliIuSVjBcIFIXrmfThNWhI3KAu0hD2vk280ncKL/a9A
	 gAV9a+cbnygVEMRK6bLgWDvC2cdn35TilpmYo2lj6Fo939gIA2CGqtSNduL75v4bvlOl1
	 r0OhXxEKl1EHsFJIHq2dRQpHr6Ou+9qICR9C3JrN2ohjFL99INLG/wuXENBiNrLHnwJfH
	 ZuVyuv44VbJzhal4N1IUb0gJwrhv9yxbXnmwt1DQLyRIX4Y73IZUpNqi3yV9dSxxCznyO
	 KyCCsiSSh5SYebzPgdSvMq35gCeNoHpnvotFIoKVkVI+mpG0xSpylsh9qFgj1IsXTlg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755525;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=GXKYBucOTHQnDloPh+5GNR2yesWK9kjgidAXOavlmyc=;
	b=mOdKRmDoNy7OOLRLBvOuvCXvpdig8xOcznklRdrjt0dywOYqUKeZ4ZgDMWQn/lE75vK/
	 oXWm5jC/zcw0pMBRBSQuN9zXpOVOX913C7DVLjckfi9OMmeUyvylRt+JmtE0MxpvpCSvy
	 QiTj8dDm6E63lxYsJvRsMNBl/UNcUGQ/1G8P2P7z4tjUPTk34XynTFwGABnRGtjv/0BJz
	 UdynE1j8ADZOLGy2mXAykswSw00xqudeBE3U5h9q8fPChrF7+gEf1By+5iJwBAJwn1LIM
	 Nju/L+YKWdCDudrXpxEQu25yc37PzVgcYEMFivpituH+904L1tvNarPk/K/5K+JQyJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Zc92Wchy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89A5E606A32D
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 18:45:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89A5E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Zc92Wchy
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-55df91cf1e0so24991cf.0
        for <linux-perf-users@vger.kernel.org>; Tue, 08 Dec 2026 10:45:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796755524; cv=none;
        d=google.com; s=arc-20260327;
        b=IR2VW8raD1pnkLm2mZRMf7XHjHBmCTryzTRGyfXh+XezNCSa2q1uxocbrY4zuB6O8q
         WpbBUX8FMvjf+ki3i+S8tWHUJnG4m30cBoQZPWxX5UH9Exod7TUs+l5mGc/meAkPBLMk
         zd+qNSNWfwAGkHF5BrikG0MpxoatI+adizmgscTZhVws+SwgixyPoHJ7HncztY09gDDr
         1j3WM6wDRWRqq/+WDti0nqwhPlTC7iCK6Jtuy+U4f5bY602+FYckijxg99zX1lytYKea
         VEdPF7EneIjnAJWisXjzgoVPpwcAeIkftZBCUiAZ6iEql4mYO0Q7m9FnhjE9CaDLxiFG
         KC6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GXKYBucOTHQnDloPh+5GNR2yesWK9kjgidAXOavlmyc=;
        fh=uCOaXJRy5c1BwUwNjyMGjRLaNRMVe57ztWPfiF+6UKY=;
        b=Sh9uw0i+Ef/8eMxMuQoERXXR9GvCdOKbz3cC1mv2qNOPAqoEnUtmCpsfxYgNlBOFYA
         +Rr8B8atK9ZfjTsEPDbsCNJyPgN6MleRaEP6uRANwMM08iYfDwvO3mSUs+Bz9fMeF4dN
         H8yvMSHxvwiAzG+5h9YeNy32FeqBW3/vdSig9I0+I6EsQ3wU7FMagp7kwKsYZ93GpemP
         tXdCEX/lOJg69JE3A7/LvZtAHnxPhJk0Dpqc3EWoaPFbicZNJsaf967aPdhs8Ftpd5o+
         XpBc7X2DpWkL5MUrZIscVFBzQfdRgmOttazDCU/QN3QGlKYVzeOGs0Ke0zcmFNKmcT6z
         mycQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796755524; x=1797360324; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GXKYBucOTHQnDloPh+5GNR2yesWK9kjgidAXOavlmyc=;
        b=Zc92WchywT+yB5Xzaz69L9YXDLIOgJfxaZ1uJ2pnP5493e2qx/VA32/yfsCfZqx6FN
         tGEouIHgCJHT2E3FQ+1dWv8cu2I9RvrHsHZcKZx5Z4iRn/YIoRqTrIiAlDjRnSr1xVXR
         27j0TJvNuiPwDDOJJ35R2SHSqT/s89xbNmc/roAmMRwdc2YjpYD+dHK5bczKo99NJBo4
         w6gQJ8HuuNOPM6Md3+1nPJvSnf6tLxijdjIYAE7w0iQsQdBRp68cq1KSajS47j4uz7cf
         UY63MJwC87uD+ICs6ydDiu/jq8YR4T+Vls9w5ZUoWyA9NhqyBfQNXxAlIAh0okT9LxNA
         Bplw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796755524; x=1797360324;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GXKYBucOTHQnDloPh+5GNR2yesWK9kjgidAXOavlmyc=;
        b=eu8VRdHa99HazCES/s9snQe99KGt3aTAjBL17hd2/W62hmQHxVkPcHqJx83veeEYx4
         lEjvo/42K3O423I0jTpxg6HLnI+QVMIwglD4VihrGvYg9aCRkYLwU0Je+olchL06AHNb
         lQX1pw7tZWVf4iMfplfHtnY9tR73Gzir7S8rcN4V88q/p4yKDM08rgSUz1jzhyKI21wm
         O04yORglIyRcKR6qoBgamKGPSI5y5UMNI5bXDkykCQGapaw3nr46QuSe6CE09yu2OIHz
         B0x2R4M7Sr6+hM8bMFUDLPL64z762YCuFIznnpgqZmsUdwuQa7MxYMfB8CDNh7m9Lbx9
         R53g==
X-Forwarded-Encrypted: i=1; AL+hErEW0blZCqN5pRL7viNKxSAieW/Lh4CjTjREM2u97E/aOgOseosWewp6YpSUNQgoklHKwsUNVgXoafyOzxmfmAYt@vger.kernel.org
X-Gm-Message-State: APuU4Z+GiwV4/CroQHKLxP1kx7KBnmHvwh6JjM7siIalG3LfnqorDPKX
	0tMsWDd5q5EhLNUw/Fgzmg1b/XN4mP7sNhAkMGV35yUC6UACMp9o8x1kOUg3JPYA0/I49YotPip
	UkINUMCUeZ6x3BsPm06MFHbhjdVOwuesShZ0TaJQu
X-Gm-Gg: AZFdTZf3V663yFYVhOpkS8TT53jBxBEEvKP2NJHlC0Z2PJSB+gtTBKqu0Oux7cCzJG5
	yKvbBkjx/0G/+NIUQ/HPgBWgMKw1eqEbRBicv3XAVbD75zAlf6wZa3pFg/jrX5+eSGtBRlPfVK3
	0srIoPuEwMZDTzo0kUx7w6AOf/KpQx0uGSYPpQ6o89uV824FxM08xHgkwdJODKSj1uFA5pHgg4G
	XPhEABZwWQL6ufLwcK7ezdKGOezf0myLolq28De6iGd/3+0xo3TNx6tUhYuI8CAp7FRdWGo++SW
	hUDuBbDtCYXeJPxlCNaUza3G9K3C2Gpmoj6WAAnhIg4umLmpIJOvWjhrY2UU+Gdglepd0VGP4gm
	cBrKca1UQtorfi5VWyui8UO+D9v4Z38UhbcBvkyP8gFhtukVxqTIBCmt+AWgOP/jRGkkeR5DmuW
	hucN128DoYqd4i
X-Received: by 2002:a05:622a:1e8c:b0:536:934f:7da2 with SMTP id
 d75a77b69052e-55e7d21cf98mr653641cf.2.1796755523543; Tue, 08 Dec 2026
 10:45:23 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207161601.1483420-1-lalitmaganti@gmail.com> <20261207161601.1483420-3-lalitmaganti@gmail.com>
In-Reply-To: <20261207161601.1483420-3-lalitmaganti@gmail.com>
From: Ian Rogers <irogers@google.com>
Date: Tue, 8 Dec 2026 10:45:11 -0800
X-Gm-Features: Aa3M54qEueTzMhDBXjCdVMPbO4eZX63xXsa0zIwQhYHN7CJgTWLwEFmx5Qx_hYY
Message-ID: <CAP-5=fVRwtmmxnKtvjhc4wO+LTTszA4mxS4LuLsnvFWyOxyf2g@mail.gmail.com>
Subject: Re: [PATCH v2 2/4] perf python: Add clockid attribute to session
To: Lalit Maganti <lalitmaganti@gmail.com>
Cc: acme@kernel.org, namhyung@kernel.org, adrian.hunter@intel.com, 
	james.clark@linaro.org, jolsa@kernel.org, mark.rutland@arm.com, 
	alexander.shishkin@linux.intel.com, peterz@infradead.org, mingo@redhat.com, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 8:16=E2=80=AFAM Lalit Maganti <lalitmaganti@gmail.co=
m> wrote:
>
> With perf record -k/--clockid, sample times come from the given clock
> instead of the perf clock, and the clock is saved in the perf.data
> header. perf.session doesn't expose it, so a script can't tell which
> clock its timestamps are in.
>
> Add a "clockid" attribute with the clockid_t from the header, or None
> if the default perf clock was used.
>
> Signed-off-by: Lalit Maganti <lalitmaganti@gmail.com>

Reviewed-by: Ian Rogers <irogers@google.com>

Thanks!
Ian

> ---
>  tools/perf/python/perf.pyi | 1 +
>  tools/perf/util/python.c   | 8 ++++++++
>  2 files changed, 9 insertions(+)
>
> diff --git a/tools/perf/python/perf.pyi b/tools/perf/python/perf.pyi
> index a206501c85d2..0fefeeb9a46e 100644
> --- a/tools/perf/python/perf.pyi
> +++ b/tools/perf/python/perf.pyi
> @@ -501,6 +501,7 @@ class session:
>          ...
>      e_machine: int
>      is_64_bit: bool
> +    clockid: Optional[int]
>      def process_events(self) -> None:
>          """Process all events in the session."""
>          ...
> diff --git a/tools/perf/util/python.c b/tools/perf/util/python.c
> index 2a9eb3fccb40..4e79b1e6ae4f 100644
> --- a/tools/perf/util/python.c
> +++ b/tools/perf/util/python.c
> @@ -5326,6 +5326,14 @@ static PyObject *pyrf_session__getattro(struct pyr=
f_session *psession, PyObject
>                         return PyBool_FromLong(sizeof(void *) =3D=3D 8);
>                 }
>         }
> +       if (!strcmp(name_str, "clockid")) {
> +               /* The clockid_t of perf record -k, None for the perf clo=
ck. */
> +               struct perf_env *env =3D perf_session__env(psession->sess=
ion);
> +
> +               if (!env->clock.enabled)
> +                       Py_RETURN_NONE;
> +               return PyLong_FromLong(env->clock.clockid);
> +       }
>         return PyObject_GenericGetAttr((PyObject *) psession, attr_name);
>  }
>
> --
> 2.56.1
>
