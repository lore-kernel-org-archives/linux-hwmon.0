Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798763436;
	b=SmFD8m/ZPehje2JTVHsJ3Z9nYsHGpCsmVmGVQR9/+5hDyDpj3ap9FuQifnDXc6JO8nT4
	 5bFYUoI2nlmg5fMewXvwzxx/lOzjyPw45hsU/N35+owUOBtyofdIQkVofiPMj2E+jfKcV
	 YZzcUp3CCOmhnJ0MFe9KisTh0ThLPwrVNmC9K+BUXJRTST4oCJ3oJ0CWTFFh1J0qB4zDn
	 X5iho8ysM1jm5Z5ZPPIho1aYPCYJaR6YWsQHAJ5FFlZwkEXN44Sgc6KXclo69DB8zhI3r
	 zS5FhTvy8PaZUCry0tYBVyEmpL7XqL6zJfOc3RbyKv2ilJ0A10bR7YSJViSALn/Fxxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798763436;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wRhqgrgmlF74PkYpYpkS8Jotvc3ENlbCsdoH7V37MVY=;
	b=1CO/P/uC/7ZG5Us6ZiwqGO/7H9Myx/PwoElEJ2Llxqw1+617ykNyFYdHt/qh8a2dTStP
	 DwS+I0nSjEWHXCplEB9xhSAMYz8uwmeK0exvsy5V8mZEzMV/pnocqkQ9F/6cS06EXz4zm
	 7uRLRAD9OPG5VK3vf3ZYwsRsfA94/XcpYLvABzCeHDsvRH4A1VcUEB+v2oeLsEu59D9r/
	 XbLTcpYgD1qI5JnYQgM40UrtsUsl6Uosy4ysMxVS941eBTU8Iyvjt4hFNguKyJMnA0PqY
	 l1qWSH18WQ4NxaQdHZCWaTxXTODMQVFm0I7GUSbZt3/cRuroEMogy7h6VXA3mQmNTbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="J/qW7I+Z";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A10D606A31F
	for <linux-hwmon@vger.kernel.org>; Fri,  1 Jan 2027 00:30:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J/qW7I+Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 435921F000C4;
	Fri,  1 Jan 2027 00:30:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798763436;
	bh=wRhqgrgmlF74PkYpYpkS8Jotvc3ENlbCsdoH7V37MVY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=J/qW7I+Z9A8FHV5wKhM2gyw23T+kclhlEXywME8HLrmXaF5aUXVx/TmNyzs84IyUm
	 Mm61waTK8ZU+txwchKoJAK6GI99uEaBoYl/Hzf4kg8cU+MisadQH9sLTQ1ztvAJTY5
	 1ilDneYV4YZGffUKIoI/3JntpkTgJ8Yfs/LoodpaLXPhLJxjwKqrz9frTbCW7Gnjq3
	 9jKvJ7rcj3A+lAm1p/okv7fZ/DHz6+G2SYkXAqmpYnvJ+xHJ42R6yjIoLCgM5YUNqv
	 x1DJJlbJ5MZPCHQt68MJpPucVyIAi6v0SxBs1XWMzOGnQRk1pVjZLnH8PfJb5qNQAK
	 bDsSYO9VdHzJw==
Message-ID: <sashiko-outbox-294386@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] Fix an interpolation overflow and the ncpXXwm474
 table
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mikhail Nezhinsky" <mikhail.nezhinsky@gmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20270101-ntc-wm474-v1-0-fee10c8b1ae1@gmail.com>
References: <20270101-ntc-wm474-v1-0-fee10c8b1ae1@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 00:30:35 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("fixp-arith: Fix overflow in fixp_linear_interpolate()"): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101-ntc-wm474-=
v1-0-fee10c8b1ae1@gmail.com
