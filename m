Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930938;
	b=V2tJ+3Q23ltY73Z8cGx+hZgt45/nLi9XtNyf3oexQc5wu0SM4+xPwAhmxAGJWSkqSHTw
	 HxYyyC8pwsxSptje/ifIsJMlQhxjfzkk/LAGU9uYbKidn69BbXSFAFv6toqf9dCw94R+B
	 oTFguGZUdf2BatTn4uE44HFuWuwCileTCgq8f80OoscKt1lvKagt5tXD2lAsoHqHqXdkq
	 THdjn1OiQRFRS1wpeObtRhQKQ/CcnFpSTfyuuFNqonKlOIvz+3feIumBtAX6wfF8RDFjD
	 9Msthx0Dc1TMQVZ7lPMVOoRMHL3Ifn/B/GYclU7UQlndTPEUobUg5Rbz/2dRKWpYcFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930938;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=bo1rW5yzE6ZqxRiUpiASNZ/RfgY5bg2tAe8PS9TH3v0=;
	b=myi92o2BFp1Mz0hbBNkDtsMiuCddLPhjAfzS5Xv/bBiom2IBM322gABnkgxbRTp4iVYD
	 WucZNVVSVVHAvPvAnmYPziSGv5ddwFbo8iRGB44k9khksQe8Hq8FlmR6WVIwQk1vVDiRB
	 hbkFTmHAgQlbJwMSk8T62SrwD8zr+eN7NCCOYGFhgrog8TFlf344ai591HVsS/CRhzrNW
	 6SR/DHW+zvZAQs8Zf+RKLL4a9+8kcDrqkdV/eIvtQc7z9uhA7h7kQ9a7zunrRBDN0aBJb
	 GRuCc41QS+maT1et37ZcFWfLSnzYkoykkHYJPjBoFp76o2rfY6872BCcVYJDoND8pLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RkDk3541;
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EF2060A383A
	for <linux-sh@vger.kernel.org>; Thu, 10 Dec 2026 19:28:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EF2060A383A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RkDk3541
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-71c451c1efeso118260eaf.1
        for <linux-sh@vger.kernel.org>; Thu, 10 Dec 2026 11:28:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796930936; x=1797535736; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bo1rW5yzE6ZqxRiUpiASNZ/RfgY5bg2tAe8PS9TH3v0=;
        b=RkDk3541k5IwovkUJ0tCnBtHVch+Qx9f5Ev+sZK7pgBb1exu7Yqqtc5KeRN14JxS03
         vSQC46oFeXGN0V5zchnzSozNJCpH7FM4La5urn6FUSM3qT4t2C0kArQuvfDsWM+8wttV
         u0nEyi+XDq+9jW/pq77fZ4qYwPsPAUffzUOb/4kF7f/PSWUXCZZBRDNjxSPbmfMRzqrq
         z6Fovkv3csitGCPa7XWRy1RVU9kq4tAVw/uI+h9HXym7+zrIxXS3UWW19V+APPmb0Qbq
         SQKekg4lIjMDR3TWiYYag8Sxkf5B2VymiZxWMNslGIbK49Ssrn01wc96rEkySSYp7kPh
         pPQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796930936; x=1797535736;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bo1rW5yzE6ZqxRiUpiASNZ/RfgY5bg2tAe8PS9TH3v0=;
        b=bI1X5itt9+3LvnNv8Z6jUBWrlo161LwPWgXus3Fz/6Y7clybmLeeqCgN8zsLr261mC
         5IMzQf8KZiTFCpQ1ykWF0NndMZLdNJMFNKNvtchgg1ZOoazVFeNAv9RdbYsNpP3krM28
         lQChbVbhfQZNP2iVp3O3H/9n5W12FIl8AUiWTN08YYdIjSMjmuO6i5YBFiL51ICXNeNd
         Jws0zGGcRQvoMt/jceVHoIBk0kCwOnlkSea8lcBo5xeDwjikSkMrZiSQLkoSJwGLe+V3
         VO4S9Jsx6neHjn435o7EzUvrRBXY/XI4FCxxESI1GlocfuBCkwn1oEt3MejWbKDHZAmF
         7Nzw==
X-Forwarded-Encrypted: i=1; AL+hErHu0F1IRvXZGwzzWqwB3XBPAxZVjYEpLIaA0i17/5EbmN+VXsHuL16b/OcAECVkLFirUeRc3SdgIQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9znhHyVfHlIxNAG+NlrLnqYH0nqxqVTqx155OUgVSvwq6nzgDU
	rcf2lWAkVPEVD3E2c1HebpiKiajicsUJ5s54Tgnz1FUGHZmjFj6iKrg6
X-Gm-Gg: AZFdTZd0uBOejxiPt2YvvOxr2NCG2hDCn6bzSPytEzzDK7JLcjyYqcaency0XeaOw2p
	D4RjTZHjdHZC6ZZHH4C0ouYHxihSz/fVG8JOqYVLk8lVzohZvCf7UHPCO7ZtDspKKxJBgNkmDF+
	FNy8gJzg79V4rXln8qtX90URHWfeSHFwc5QD/5EBSLXG3qfXpsITArNSYDyuw4KTl4dsMXBBDIy
	Hf7RZchRuJ6AfK2bsP6aN2N9aDbXVuLJYGODOwEXOuF0NaK0WFbUNJx96QGUp5qO6vF43lMNkao
	aVH9Uc5i4UwWZ1iAIJLmxHJ8wZxyjP/gCedSarZBDuL9WNAl1GtzgLQhFTKymyafXvsPd2n5Wzq
	jZlO+mmP7SMSm6behv9J44eSTz/pd+Gjo316mRILDXcSM7HYlrlH6GnUl7Jyeeon0pItlyFX+LE
	iLIfDCBZacB6NFcye29QZ+ajMT1Sko78BHbggq/DZsP2NwdccyWpf752GB/k9FjytOz4yKev4+F
	oKXsPw356kgQwx9Z6Y84/YAsRZ5EDE5cUeDYKqZ+kq5lY23dSgqcbcHelOwjD/8W+lMmPTttF2H
	HUZ9/bh1OIsJVUDlViuxoQ0eHBZ9NxddyuRQbZ/TVLvETkBqrPp3p8YpH6FV+iGro02zOcN8aED
	zyL87A4qPlEDXx9xE1gN+AfqviU4m/tr6MpPQ6mAeYZ2gz+h/OgEoozRF+LCO9C18ZPklktChaV
	5xQw0vrzN4OJHBCvTyCGHcop3XppscIKpLekgyc3p0AXvHfRRUiTGWpU6YNTRb7jPNr+C2ZQu/3
	6zx
X-Received: by 2002:a05:6820:169e:b0:71b:79df:90c with SMTP id 006d021491bc7-71c29ba2341mr5896847eaf.79.1796930936142;
        Thu, 10 Dec 2026 11:28:56 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4fad331c452sm845fac.0.2026.12.10.11.28.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:28:55 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 12:28:38 -0700
Subject: [PATCH v2 8/8] serial: core: submit framed messages with io_uring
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
Message-Id: <20261210-submit-serial-framed-tx-v1-v2-8-60c1edb6974d@gmail.com>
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

Accept TIOCSERWRITEMSG as an io_uring command on writable serial TTYs.
Use the same copying, preflight, transmitter ownership and progress
reporting as the ioctl. Check the file access mode and TTY error state
before deferring the command. Use unbound workers for TTY commands that
wait for the transmitter or an idle interval.

A worker is not the submitting process for TTY job control. Reject async
transmission when TOSTOP is set, under the termios lock and before
accessing hardware. The synchronous ioctl remains available in that mode.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/serial_core.c | 54 +++++++++++++++++++++++++++++++++++-----
 drivers/tty/tty_io.c             |  2 ++
 include/uapi/linux/serial.h      |  7 ++++++
 3 files changed, 57 insertions(+), 6 deletions(-)

diff --git a/drivers/tty/serial/serial_core.c b/drivers/tty/serial/serial_core.c
index 30ba0f6c6b78..3b856d43a400 100644
--- a/drivers/tty/serial/serial_core.c
+++ b/drivers/tty/serial/serial_core.c
@@ -17,6 +17,9 @@
 #include <linux/ctype.h>
 #include <linux/gpio/consumer.h>
 #include <linux/hrtimer.h>
+#ifdef CONFIG_IO_URING
+#include <linux/io_uring/cmd.h>
+#endif
 #include <linux/kernel.h>
 #include <linux/of.h>
 #include <linux/pm_runtime.h>
@@ -1090,6 +1093,7 @@ struct uart_framed_message {
 	struct serial_ioc_transfer *transfers;
 	u8 *tx_buf;
 	size_t total_bytes;
+	bool async;
 };
 
 static void uart_framed_message_free(struct uart_framed_message *message)
@@ -1348,6 +1352,9 @@ static int uart_framed_preflight(struct tty_struct *tty,
 	if (!tty_port_initialized(&uport->state->port) || !uport->port_dev ||
 	    uport->suspended || uport->flags & UPF_DEAD)
 		return -EIO;
+	/* A worker cannot perform job control on behalf of the submitter. */
+	if (message->async && L_TOSTOP(tty))
+		return -EOPNOTSUPP;
 	if (uart_console_registered(uport) ||
 	    uport->iso7816.flags & SER_ISO7816_ENABLED)
 		return -EOPNOTSUPP;
@@ -1643,14 +1650,17 @@ static int uart_framed_write(struct tty_struct *tty,
 }
 
 static int uart_write_framed_message(struct tty_struct *tty,
-				     struct serial_ioc_message __user *user)
+				     struct serial_ioc_message __user *user,
+				     bool async)
 {
-	struct uart_framed_message message = {};
+	struct uart_framed_message message = { .async = async };
 	int ret;
 
-	ret = L_TOSTOP(tty) ? tty_check_change(tty) : 0;
-	if (ret)
-		return ret;
+	if (!async && L_TOSTOP(tty)) {
+		ret = tty_check_change(tty);
+		if (ret)
+			return ret;
+	}
 	ret = uart_framed_copy_header(user, &message.header);
 	if (ret)
 		return ret;
@@ -1665,6 +1675,35 @@ static int uart_write_framed_message(struct tty_struct *tty,
 	return ret;
 }
 
+#ifdef CONFIG_IO_URING
+static int uart_uring_cmd(struct tty_struct *tty, struct io_uring_cmd *cmd,
+			  unsigned int issue_flags)
+{
+	const struct io_uring_sqe *sqe = cmd->sqe;
+	int ret;
+
+	if (cmd->cmd_op != TIOCSERWRITEMSG)
+		return -EOPNOTSUPP;
+	if (!(cmd->file->f_mode & FMODE_WRITE))
+		return -EBADF;
+	if (tty_io_error(tty))
+		return -EIO;
+	if (READ_ONCE(sqe->ioprio) || READ_ONCE(sqe->__pad1) ||
+	    READ_ONCE(sqe->len) || READ_ONCE(sqe->uring_cmd_flags) ||
+	    READ_ONCE(sqe->buf_index) || READ_ONCE(sqe->file_index) ||
+	    READ_ONCE(sqe->addr3) || READ_ONCE(sqe->__pad2[0]))
+		return -EINVAL;
+
+	if (issue_flags & IO_URING_F_NONBLOCK)
+		return -EAGAIN;
+
+	ret = uart_write_framed_message(tty,
+					u64_to_user_ptr(READ_ONCE(sqe->addr)),
+					true);
+	return ret == -ERESTARTSYS ? -EINTR : ret;
+}
+#endif
+
 /**
  * uart_get_lsr_info - get line status register info
  * @tty: tty associated with the UART
@@ -2209,7 +2248,7 @@ uart_ioctl(struct tty_struct *tty, unsigned int cmd, unsigned long arg)
 	if (cmd == TIOCGSERMSGCAPS)
 		return uart_get_framed_caps(tty, uarg);
 	if (cmd == TIOCSERWRITEMSG)
-		return uart_write_framed_message(tty, uarg);
+		return uart_write_framed_message(tty, uarg, false);
 
 	/* This should only be used when the hardware is present. */
 	if (cmd == TIOCMIWAIT)
@@ -3363,6 +3402,9 @@ static const struct tty_operations uart_ops = {
 	.chars_in_buffer= uart_chars_in_buffer,
 	.flush_buffer	= uart_flush_buffer,
 	.ioctl		= uart_ioctl,
+#ifdef CONFIG_IO_URING
+	.uring_cmd	= uart_uring_cmd,
+#endif
 	.throttle	= uart_throttle,
 	.unthrottle	= uart_unthrottle,
 	.send_xchar	= uart_send_xchar,
diff --git a/drivers/tty/tty_io.c b/drivers/tty/tty_io.c
index cdd7e7134bbc..11cc06da8139 100644
--- a/drivers/tty/tty_io.c
+++ b/drivers/tty/tty_io.c
@@ -491,6 +491,7 @@ static const struct file_operations tty_fops = {
 	.unlocked_ioctl	= tty_ioctl,
 	.compat_ioctl	= tty_compat_ioctl,
 #ifdef CONFIG_IO_URING
+	.fop_flags	= FOP_URING_CMD_UNBOUND,
 	.uring_cmd	= tty_uring_cmd,
 #endif
 	.open		= tty_open,
@@ -508,6 +509,7 @@ static const struct file_operations console_fops = {
 	.unlocked_ioctl	= tty_ioctl,
 	.compat_ioctl	= tty_compat_ioctl,
 #ifdef CONFIG_IO_URING
+	.fop_flags	= FOP_URING_CMD_UNBOUND,
 	.uring_cmd	= tty_uring_cmd,
 #endif
 	.open		= tty_open,
diff --git a/include/uapi/linux/serial.h b/include/uapi/linux/serial.h
index 309a91ea73c7..44865dd25d9a 100644
--- a/include/uapi/linux/serial.h
+++ b/include/uapi/linux/serial.h
@@ -194,6 +194,13 @@ struct serial_iso7816 {
  * interface guarantee that the frame can be queued to hardware without an
  * additional idle gap between its characters.  Timing values are in
  * nanoseconds.
+ *
+ * A message can also be submitted as an IORING_OP_URING_CMD with cmd_op
+ * TIOCSERWRITEMSG and addr pointing to its struct serial_ioc_message.
+ * Use the ioctl when TOSTOP is set; async submission returns EOPNOTSUPP.
+ * Keep the header, transfers and payloads valid until completion. Set
+ * completed_transfers and completed_bytes to zero before each submission;
+ * an error before the kernel accepts the header leaves them unchanged.
  */
 /* serial_ioc_message_caps.flags */
 #define SERIAL_MSG_CAP_RS485	_BITUL(0)

-- 
2.53.0

