Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930930;
	b=4sDDtE63Bo6URMptwu+1ZEkm68UU8CZOV2GXy2H0Yzi+NJr6DgTSLtRkCAwQkTvN3aNa
	 qD1PfBmO7goEIX6hDAhmpYFhS05qjtK7urNXnW1QRhS6R09tdQXes0OhrTmVZPA9nDZHg
	 oTXyGHUhH8tON8AC2yM3zJz1RQiPcI3WHLjxpQUONUh5AOcNxYToCSb71yb1+GRa/k0tN
	 HFS0OnEbNWRwbRecQRYSjL/lRaZ4+blqBpqvroe2YwzNuROu52dBloD7fjs1o1HJz4lVg
	 VTymaFIbTxZ/0awTDaCq2Vsp3+b2piuKrM9/fb0oxhXlB9+8vyMxGASAF3n1oX/9Esw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Di3xmp7mCfAAJvzJ9KGTywTwCsybadu3Trw4pkcUc+k=;
	b=YHNti60IvTYD3STr1Aid+FQdtEiTAwF5xt7mE59J8qnNiws+xCsmODbSz+hI+UyOqVvP
	 0+EvtulqI+J0mFdBnSMP7OKoC8ltxk0BXtu/LiF+bJYky9vyXc5p0JQvoax6zFuQNKxks
	 kwE1fSm0i1lE3R5o6eRgTi9w3dizYZHUqVngCfi0fF4KT6vvGG3rCOj1eyCUZaqXMoLkB
	 WthUIfLGEm36VhsZLvUKEbfJlv3XZpH2bo+LmrBSNFBE8VvZkERp6Wv9Wg9qfpoySb701
	 LxKBwfB1kMyEdX5liavbxDNSaZfJ/zA/Gif6QjogwrBFykX2RP60CaUdvUBydnbNYMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FZ7Uj2w9;
	arc=none smtp.remote-ip=209.85.160.41
Received: from mail-oa1-f41.google.com (mail-oa1-f41.google.com [209.85.160.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01145606A338
	for <linux-sh@vger.kernel.org>; Thu, 10 Dec 2026 19:28:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01145606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FZ7Uj2w9
Received: by mail-oa1-f41.google.com with SMTP id 586e51a60fabf-4b563403c7eso6190fac.1
        for <linux-sh@vger.kernel.org>; Thu, 10 Dec 2026 11:28:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796930928; x=1797535728; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Di3xmp7mCfAAJvzJ9KGTywTwCsybadu3Trw4pkcUc+k=;
        b=FZ7Uj2w9vmUgtccmJLR2fbZTH8apZi4PY+zpzE1IMTpcrvTfxeqC4C9lls/0Y4j+M5
         Dsml+UpXiMnxnAzX3ZBUuciQaXjAwYLhY+sUa7KRVnMN+L9jR3Tp7R8VbPgv0/hCO2dw
         TLiNCKVTYjoK658Owm1pZqKXi96hlVi0lHBwKFDX2R+MnLuIDvWb2M2hnAUYwN2s0c8X
         9IB0nptrrUIafYjeVUIL82S47hrqYUVavticXz5FzwcnmnocK6vnagvn0U8knJdPe/F2
         hcmZVIBvsIbJivMkC2BXozeaDIqyTu9EQftYzWxMKQjWjunalE9idLFMOxTm2X8u8ISc
         KA8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796930928; x=1797535728;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Di3xmp7mCfAAJvzJ9KGTywTwCsybadu3Trw4pkcUc+k=;
        b=g7X+R9JEEHohPE150vczP/W7CX44wxZUdeRMym4EyM5FcSwhZxuRyXRkSurKL1pg5e
         ZJgI19lrkbFL7cXE9AtOzV5vnO9Irjaj2sDN5KGDNTR2uwxaUJEe4GJvDWlbpR5eIE+P
         zkR09Y97DltlzVX7Axy3RS98f5dNfNtnW9Bmn4Wax7Cuk0NH3rNvPjWXT/VYWJvdO4PZ
         T1zaQFSmrRLlELMJkEXziTzq2Z8C38zBUOGa37DfKP4m40y5qnfRzZDZ5hprLCcfJX62
         kMN+s8V8Ay1WENN8qYQo5u/rJUYlOAVMAYX+tsowQ0MQ9forO5PyZj0ttw4ad3P1f7k+
         xGTg==
X-Forwarded-Encrypted: i=1; AL+hErEB6OqFzfxb5wp8DYdOAFpOgvSPIzgWYntdtXttGQYCeKz0NLq36e8vPcrL/JcwcaySMMug2pQVWQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9ADmSNo3fm6qbc9Qa/jZWDDQg8rAcAXjVKsdnw4EjDC2A1dk/Z
	7VvbU+9UyrduiAPrOGl8QlT9p3RJ+bNhxTMHKOPq2KSOkocjhodBJYeO
X-Gm-Gg: AZFdTZfegBFcMGsbERVet3IcKwi7uHPJ9ppxNa1gISIdICkl6vqHqF2SIZcICArrxHm
	lekQRZSaXlwq3CDDULg/wb5LorhRdcsNzh7Aa+/F1sxo2SluK5r/i6BSvoQ0OHpswnCRQk0xqib
	GDRZP28zvRrhr1fAdp9qMm+RfrcuSmKECo51DTvTrF6ZUAy5byA/4VmyH1a8PD+UhvTPNrb2kgB
	7OV9wI0zpePx6bNVIsZw+P1WF3O59w6kCGR6lIhii5MO7tlC/8ecOQtqc92eNGBMUIwja5vmU6d
	zoHzazHwvVQLLbVnzrZHXYhTNcIhYMEEXLiHMUqvFKTLWjJlaDRrKef/nr0BomKmAYUOOw9pwiC
	9cssdzspPTHcH58jNbpdFOLUpN8er7G4VxcgniGMVY/mQ/sX9yAQuU+7agD70iyoykKKJUSUedY
	1yiNRmo27zcDfm+8WFQijHe2mHH8N5sQTgEeEgi29YDQd52JnSgo04jNLMs6/ZSnLFfY/XBkrHi
	VjohMGX+VlK99aWPnMQt7u6g6J7AZoCPNdwNdI1ucqCkKRGXloAU99FAULe6KinveMa5lMpYyPy
	brzXHcsu7wOEFN5Z8dF76mBJcgJsNPp0OjbELfCHxe6xsyIX4GDDTdfxvn223/Q4dsBUVguN7gE
	7VSx5FchIsjJYWBK9t59TEE6fID6TLRPheS8FY4Oq1f8KQMrM6nN3WRrnT60CiC00R76Q6nPF7k
	qyyqvnY6+h2vgSHAOnnHkolYoiz3s8o6KGC0VxJGYWOYqZGz39sFo3MP0xtyX3WhZL7CFFzVs/j
	ePJjg==
X-Received: by 2002:a05:6870:2248:b0:4ad:5b29:c628 with SMTP id 586e51a60fabf-4fac396fbfdmr104630fac.23.1796930928467;
        Thu, 10 Dec 2026 11:28:48 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4fad331c452sm845fac.0.2026.12.10.11.28.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:28:47 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 12:28:34 -0700
Subject: [PATCH v2 4/8] serial: 8250_dw: enable framed transmit on standard
 ports
X-Mailing-List: linux-sh@vger.kernel.org
List-Id: <linux-sh.vger.kernel.org>
List-Post: <mailto:linux-sh@vger.kernel.org>
List-Help: <mailto:linux-sh+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sh+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sh+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sh+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-serial-framed-tx-v1-v2-4-60c1edb6974d@gmail.com>
References: <20261210-submit-serial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com>
In-Reply-To: <20261210-submit-serial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Matt Turner <mattst88@gmail.com>, Magnus Lindholm <linmag7@gmail.com>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Shrikanth Hegde <sshegde@linux.ibm.com>, 
 Yoshinori Sato <ysato@users.sourceforge.jp>, Rich Felker <dalias@libc.org>, 
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, 
 "David S. Miller" <davem@davemloft.net>, 
 Andreas Larsson <andreas@gaisler.com>, Chris Zankel <chris@zankel.net>, 
 Max Filippov <jcmvbkbc@gmail.com>, Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>
Cc: Jens Axboe <axboe@kernel.dk>, linux-kernel@vger.kernel.org, 
 linux-arch@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-api@vger.kernel.org, io-uring@vger.kernel.org, 
 linux-alpha@vger.kernel.org, linux-mips@vger.kernel.org, 
 linux-parisc@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 linux-sh@vger.kernel.org, sparclinux@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Opt standard DesignWare UARTs into framed transmission when the FIFO
depth is known from firmware or the component parameter register.
Bound PIO prefill to 256 bytes. After autoconfiguration, also limit it
to the active FIFO depth and TX load size.

Leave ports with integration quirks or skipped hardware setup out of
the opt-in.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index a5e893e45959..79c4cbe264ff 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -54,6 +54,8 @@
 #define DW_UART_QUIRK_IER_KICK		BIT(6)
 #define DW_UART_QUIRK_SKIP_EMPTY_FIFO_READ	BIT(7)
 
+#define DW_UART_FRAMED_TX_MAX		256U
+
 /*
  * Number of consecutive IIR_NO_INT interrupts required to trigger interrupt
  * storm prevention code.
@@ -765,8 +767,11 @@ static int dw8250_probe(struct platform_device *pdev)
 
 	dw8250_setup_dma_filter(p, data);
 
-	if (!data->skip_autocfg)
+	if (!data->skip_autocfg) {
 		dw8250_setup_port(p);
+		if (!data->pdata || !data->pdata->quirks)
+			p->framed_tx_max = min(p->fifosize, DW_UART_FRAMED_TX_MAX);
+	}
 
 	/* If we have a valid fifosize, try hooking up DMA */
 	if (p->fifosize) {

-- 
2.53.0

