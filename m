Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796121786;
	b=u3nkl1NZcJ7WSlXKoWGapB30fbW0M/uX2ibweN5y7Wc+OAEilmHJ43bKSvcQybnQFBs2
	 qBDI4QM0Alo5XQv5v4PUTgpaHjEbg6mMaq12NOF7gcmwUJvNp2XQuJclyAMdHLMKaDGqO
	 XwiLR/1F0DAN+RXo16o9Eb76Ovi2cXHQYeBiEEubd75sCeGBd8xwK+tnAB1Bzd88nrgzr
	 9+JuouWV5CUuXpDTc4OgnbOqzGBeaHtm1CpA+DKqG/pK/XHbC30fyQ4AXAMoNgg+Jbidw
	 x6wVHL9GHB2RcNZPQhP8g8emPHFzp+p0RiyhoOXVaeHt3YqYNA5Z74+NILDotD/lYAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796121786;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Rh4bUwSLUol2ks25jeVMWk+qs9Lg/8d1fWEYchjyLks=;
	b=z95MGUS7lS1sBnz1ZhMrUScdPgkJtJIN5hkv/llodMo73h1/0qh/fPCi5EUbKkWXUmbJ
	 gGxdwJihInsMzRO8UrFRa7l4zPbUwOMjLsLi1+vd26NqvYP/CjWlVISGeet+wj89N1x48
	 F8DVP4RwrhpnBCjvgiJWlgCi4C7Rlfq3z50/i9mKTX16CkfPFNsufeo8bOdBX9v8fybIq
	 g7dJy5j7vGnpD4QYU7+ARMmkjZfywXbaX3ztYSH/R4e9zB1RJs3O4FI8n8bXS/ICjND4j
	 QXkvgvVHyNAo6sha6+knh/w3QlHZlAlIqDkOngsgEtU2RItLMNblnWvaI1IoWi8aAlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jyef9HDb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE869606A32D
	for <linux-sh@vger.kernel.org>; Tue,  1 Dec 2026 10:43:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jyef9HDb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AECF1F00919
	for <linux-sh@vger.kernel.org>; Tue,  1 Dec 2026 10:43:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796121786;
	bh=Rh4bUwSLUol2ks25jeVMWk+qs9Lg/8d1fWEYchjyLks=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Jyef9HDb7zkyp2Qk1vgSJbTXdBMOZ2gvpusSO6l28pXx/U3xXHCQWsPAkgPgHADek
	 kqQj0K41tljjXWx2y1wuedFr89kmJsvXMYfAexWE7AV5KnmQK7sziWzBlePoScXpIo
	 d216FsMqlZX722g0vE+rgP14UxI1lcJrHWqmytRL/tAi5mDE5aKI7L4Nsn02CsXgAu
	 qLIctw16FmBZU5PJ91WRs+5Z/WcvFUN6pEBIHIq8aHDSZNxg32P0vrcsSEgltx/xpU
	 mweNipkpMRO7DIrNcs2AtzpB5Irqp3UTSUHUavAxC3PkuhNWq1oUThzrzGuFjgO0kb
	 n1CX1zLxnMpcQ==
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c3683264fcso173026e87.2
        for <linux-sh@vger.kernel.org>; Tue, 01 Dec 2026 02:43:06 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGPbfOcWoP1WkB34CmrZWVvoBeB9bIJLlSdgGxhBSTjgG0y5ZnpPBv/PzkYJ+/zSvpQLh9wfMg3Qw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9LyJ4UI/0iYrkq6TqyVmveBx+MosvgzyruCnOlI+Ak6zsw1NU+
	RWQUZ2Zjgw+54hmOljgqjyUCY8blOSImZZHD5TxiuRBDoxOGBihCynzdJhUmyCpK6pxA8yc/qWH
	EJZmBi6rMXwB43Dz6y5s9FhsJdBCqxak=
X-Received: by 2002:a05:6512:3b93:b0:5c1:4fd3:bfb4 with SMTP id
 2adb3069b0e04-5c1bc8a2793mr10635086e87.62.1796121785198; Tue, 01 Dec 2026
 02:43:05 -0800 (PST)
X-Mailing-List: linux-sh@vger.kernel.org
List-Id: <linux-sh.vger.kernel.org>
List-Post: <mailto:linux-sh@vger.kernel.org>
List-Help: <mailto:linux-sh+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sh+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sh+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sh+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124143333.3197625-1-arnd@kernel.org>
In-Reply-To: <20261124143333.3197625-1-arnd@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 11:42:52 +0100
X-Gmail-Original-Message-ID: <CAD++jL=+74x6Yu_74jvqKdvCAouV1uzqAfErTcWhSOCDqmvytw@mail.gmail.com>
X-Gm-Features: Aa3M54qNXrNRvnUKJy6NXL4XFV6eraU_J6Y3Ch0yuIO7YB67ozEtR8xRkCl6FU4
Message-ID: <CAD++jL=+74x6Yu_74jvqKdvCAouV1uzqAfErTcWhSOCDqmvytw@mail.gmail.com>
Subject: Re: [PATCH] sh: rsk: stop including linux/gpio.h
To: Arnd Bergmann <arnd@kernel.org>
Cc: Yoshinori Sato <ysato@users.sourceforge.jp>, Rich Felker <dalias@libc.org>, 
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, Arnd Bergmann <arnd@arndb.de>, 
	Bartosz Golaszewski <brgl@kernel.org>, Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, linux-sh@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 3:33=E2=80=AFPM Arnd Bergmann <arnd@kernel.org> wro=
te:

> From: Arnd Bergmann <arnd@arndb.de>
>
> This is one of the last files to include the old header. Drop
> it here so we can remove the file.
>
> Cc: Bartosz Golaszewski <brgl@kernel.org>
> Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>
> Cc: Linus Walleij <linusw@kernel.org>
> Signed-off-by: Arnd Bergmann <arnd@arndb.de>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
