Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796192462;
	b=Ynnn7zcadAD7JzHbpNhPHRqbQw0bcg/nhzplXBF3W/Ygdu2FTI9dJluC/fm+clNN2N8m
	 Smcdeed9LI/AyUok8ay3tpNkmjLqPtLTnfRNiTr7meJzTFumGJiESUmOLgHEs01MQWzuH
	 JDLU6v5fU1OJlNNsQ5YnJOyqm4u0+f2POQBP8sMSHSyihSLydHzzI52X+OsX3t9wSuo4/
	 IwpS/c3UkbdQBVjEd8EVwOJcyDHyJDNUcMW0TJotZ4OpcLSvVs34ifC3GPFT0wbs1WyEk
	 ksRJmz6MK+2eQgHNzJAcoliXvWDK2PaVTP9+okmlhN/t2uG9bfNy0tE1fSWsStLAvlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796192462;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=yyytEABmliJXU7+OEdRQxZRVPhWqSTv6c/q7jJoG6Qk=;
	b=y52XRcSYFqwvFuVmUR6Lj6gbAHyfnV8voTfmEUCvgCu3NTkMukUuxycp6XEofEhHdTpX
	 o52Jwjbhazk3pDibsTcV+c564E3Yj9WxaEV+mzD2++ldukp6AqXTDiCAgbD8Ts79EpTDj
	 3wo7R6Db4DyvBvPk5Mfl2m72WCKHYGNyqbx4zbULLcC3lo9PlAvmGgIMg11VZzeROK2iK
	 iiEdOX+jAYp0gPx8RuRflOJDJxcgJmhaQajWWSU6ElO+dQgKQ6f6fL2kUWccTy5hSc+yI
	 8+0o/HgHeBLVjiSK2lts+2MX1LfmiJF7H09TiiXIVfJiyD9q+V0a0yupDeaUqPi3Fvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OAnLDeNb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AD93606A31A
	for <linux-hwmon@vger.kernel.org>; Wed,  2 Dec 2026 06:21:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OAnLDeNb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDED31F00893;
	Wed,  2 Dec 2026 06:21:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796192461;
	bh=yyytEABmliJXU7+OEdRQxZRVPhWqSTv6c/q7jJoG6Qk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OAnLDeNbusLbLb6A0ZLvODNDt6Sl5sZaElYbG/1Io0JNZPchfhF7mBR4EFaaNmrMb
	 XzMy0rZAHiavLsLNYFqkoT7H4KzMlJ2lKSZldAaiQb2m4Ck7RUkRF1Qw6EoZ9b9/ad
	 fG0hMNcjz2yM0r/Nsfz/WjY5W9F5gNHr0NncBAvLTyZnXFIa9qp1aiwTMYVSS9SlzD
	 n0F65/H6smEOOos+S4O9wITMi+n7bCvBbuzKyDYVS1pkyMSQrkQuAw373ZPT5N++jR
	 0LqO06NUF96m9Zzyg2Xyl8k9sE3c1GjfG5xZbz1g37MVuYrE6mpR9AcYjbqVRfYVNQ
	 XZEwE5dWEz9GA==
Message-ID: <sashiko-outbox-244953@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/2] hwmon: pmbus: Add support for Richtek RTQ2886B
Reply-To: sashiko-reviews@lists.linux.dev
To: cy_huang@richtek.com
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <cover.1796191594.git.cy_huang@richtek.com>
References: <cover.1796191594.git.cy_huang@richtek.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 06:21:01 +0000
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796191594.gi=
t.cy_huang@richtek.com
